# . ver.sh [VERSION] : the version stamped into what is built next (default: the last release, so hand-built apps install over released ones)
VNAME=${1:-$(git describe --tags --abbrev=0 --match '[0-9]*' 2>/dev/null)}
if [ -n "$VNAME" ]; then IFS=. read -r a b c <<<"$VNAME"; export VNAME VCODE=$((a*10000+${b:-0}*100+${c:-0})); fi
