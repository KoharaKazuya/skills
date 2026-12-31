#!/usr/bin/env bash
# Claude Code の statusLine。stdin の JSON を読み、1 行を stdout に出す。依存は bash、jq、git だけ。
# 表示: branch* | model effort | ctx ███▋░░░░░░ 37% | 5h ██▍░░░░░░░ 24% (2h13m) 7d ████▏░░░░░ 41% (3d11h)
# 端末の幅(COLUMNS - 4)に収まらないときは、重要でないものから順に省く(段階は jq 内の tier を参照)。
input="$(cat)"

dir="$(jq -r '.workspace.current_dir // .cwd // empty' <<<"$input" 2>/dev/null)"
[ -n "$dir" ] || dir="$PWD"

# 使える幅。COLUMNS が数値でないか 4 以下なら 0(省かずに全部出す)。左右の余白に 4 桁を空ける
max=0
case "${COLUMNS:-}" in
  "" | *[!0-9]*) ;;
  *) [ "$COLUMNS" -gt 4 ] && max=$((COLUMNS - 4)) ;;
esac

# ブランチ名 (detached HEAD なら短縮 SHA) と、未コミット変更があれば黄色の * を出す。Git 管理外なら何も出さない。
# 長いブランチ名は、24 桁を超えたら末尾を … にして切る。
git_part=""
if status="$(cd "$dir" 2>/dev/null && timeout 1 git --no-optional-locks status --porcelain=v2 --branch 2>/dev/null)"; then
  head="" oid="" dirty=""
  while IFS= read -r line; do
    case "$line" in
      "# branch.head "*) head="${line#"# branch.head "}" ;;
      "# branch.oid "*) oid="${line#"# branch.oid "}" ;;
      "#"* | "") ;;
      *) dirty=1 ;;
    esac
  done <<<"$status"
  name="$head"
  if [ "$head" = "(detached)" ] && [ -n "$oid" ] && [ "$oid" != "(initial)" ]; then name="${oid:0:7}"; fi
  if [ "${#name}" -gt 24 ]; then name="${name:0:23}…"; fi
  if [ -n "$name" ]; then
    git_part=$'\e[36m'"$name"$'\e[0m'
    [ -z "$dirty" ] || git_part+=$'\e[33m*\e[0m'
  fi
fi

jq -rj --arg git "$git_part" --argjson now "$(date +%s)" --argjson max "$max" '
  def esc: "\u001b[";
  def rep($s; $n): [range(0; $n) | $s] | join("");
  def plain: gsub("\u001b\\[[0-9;]*m"; "");
  def remaining($t):
    if ($t | type) != "number" then ""
    else ($t - $now) as $sec
      | if $sec <= 0 or $sec > 400 * 86400 then ""
        else ($sec / 60 | floor) as $min
          | ($min / 1440 | floor) as $d
          | (($min % 1440) / 60 | floor) as $h
          | ($min % 60) as $m
          | (if $d >= 1 then "\($d)d\($h)h" elif $min >= 60 then "\($h)h\($m)m" else "\($m)m" end) as $text
          | " " + esc + "2m(" + $text + ")" + esc + "0m"
        end
    end;
  # $w 文字幅、1/8 刻みのプログレスバー。塗りは使用率で色分けし、空きは dim の ░
  def bar($p; $w):
    ($p / 100 * $w * 8 | round) as $e
    | ($e / 8 | floor) as $full
    | ($e % 8) as $frac
    | (rep("█"; $full) + (if $frac > 0 then "▏▎▍▌▋▊▉"[$frac - 1 : $frac] else "" end)) as $filled
    | rep("░"; $w - $full - (if $frac > 0 then 1 else 0 end)) as $empty
    | (if $p >= 90 then "31m" elif $p >= 80 then "33m" else "32m" end) as $c
    | (if $filled != "" then esc + $c + $filled + esc + "0m" else "" end)
      + (if $empty != "" then esc + "2m" + $empty + esc + "0m" else "" end);
  def pct($p): ($p | type) == "number" and $p >= 0 and $p <= 100;
  # $o: バーの幅 bw(0 ならバーなし)と、残り時間を出すか time
  def limit($label; $w; $o):
    if pct($w.used_percentage)
    then "\($label) "
      + (if $o.bw > 0 then bar($w.used_percentage; $o.bw) + " " else "" end)
      + "\($w.used_percentage | round)%"
      + (if $o.time then remaining($w.resets_at) else "" end)
    else empty end;

  # 省く段階。0 が全部入りで、数字が増えるほど省く(7 が最小)
  #   1: 5h・7d のバーを 5 桁に  2: ctx のバーも 5 桁に  3: 残り時間を外す  4: バーを外す(% だけ)
  #   5: 7d を外す  6: 推論の強さを外す  7: 5h を外す
  def line($t):
    { rbw: (if $t >= 4 then 0 elif $t >= 1 then 5 else 10 end),
      cbw: (if $t >= 4 then 0 elif $t >= 2 then 5 else 10 end),
      time: ($t < 3) } as $o
    | (.effort.level | if type == "string" and . != "" and $t < 6 then " " + esc + "2m" + . + esc + "0m" else "" end) as $effort
    | (.context_window.used_percentage
        | if pct(.) then "ctx " + (if $o.cbw > 0 then bar(.; $o.cbw) + " " else "" end) + "\(. | round)%" else "" end) as $ctx
    | ([ (if $t < 7 then limit("5h"; .rate_limits.five_hour; {bw: $o.rbw, time: $o.time}) else empty end),
         (if $t < 5 then limit("7d"; .rate_limits.seven_day; {bw: $o.rbw, time: $o.time}) else empty end) ]
       | join(" ")) as $rate
    | [
        (if $git != "" then $git else empty end),
        ((.model.display_name // .model.id // empty) as $m | if $m == null then empty else $m + $effort end),
        (if $ctx != "" then $ctx else empty end),
        (if $rate != "" then $rate else empty end)
      ] | join(" | ");

  . as $in
  | first(range(0; 8) as $t | ($in | line($t)) | select($t == 7 or $max == 0 or (plain | length) <= $max))
' <<<"$input" 2>/dev/null

exit 0
