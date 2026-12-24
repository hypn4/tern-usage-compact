#!/bin/sh
# Run after a Tern update: the sheet leans on Tern's internal .wg-usage-* names.
# Needs `tern` and `jq`. Shots land in the folder it prints.
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
tern --version
tern plugin test plugin tests --out "$out"

# count SHOT CLASS N: N elements of that class show in the bar.
count() {
	n=$(jq --arg c "$2" '[.elements[] | select(.visible and .rect[2] > 0 and .rect[3] > 0
		and (.path | contains("#widgetbar") and (contains("wg-usage-room") | not)
			and (split(">") | last | split(".") | index($c)))) ] | length' "$out/bar/$1.layout.json")
	[ "$n" = "$3" ] || { echo "check.sh: $1: $n .$2 show, not $3" >&2; exit 1; }
}
# fits SHOT: nothing visible in the bar passes the window's right edge.
fits() {
	jq -e '.viewport.width as $w | [.elements[] | select(.visible and (.path | contains("#widgetbar")))
		| .rect[0] + .rect[2]] | length > 0 and max <= $w' "$out/bar/$1.layout.json" >/dev/null ||
		{ echo "check.sh: $1: the bar overflows" >&2; exit 1; }
}
# gaps SHOT N...: the px between neighbouring widgets, from the left.
gaps() {
	shot=$1
	shift
	got=$(jq -r '[.elements[] | select(.visible and .rect[2] > 0
		and (.path | test("div\\.wg-row>div\\.wg(\\.[a-z]+)*$"))) | .rect] | sort_by(.[0])
		| [range(1; length) as $i | .[$i][0] - .[$i - 1][0] - .[$i - 1][2] | round] | join(" ")' \
		"$out/bar/$shot.layout.json")
	[ "$got" = "$*" ] || { echo "check.sh: $shot: gaps are $got, not $*" >&2; exit 1; }
}
count wide wg-usage-v 3
count wide wg-usage-k 3
count wide wg-usage-r 3
for shot in narrow tiny sidebar; do
	count $shot wg-usage-v 3
	count $shot wg-usage-k 0
	count $shot wg-usage-r 0
	fits $shot
done
count styles-wide wg-usage-v 4
count styles wg-usage-v 2
count styles wg-usage-k 0
# spacer, two usage widgets, version
gaps styles-wide 18 18 18
gaps styles 18 10 18
gaps pills 18 18 18
gaps divided 18 18 18
echo "all checks passed: $out"
