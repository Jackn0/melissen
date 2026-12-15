set -eu
mod=$1
id=${mod//./-}
target=.out/${mod//.//}.olean
test -s "$target"
out=logs/$id-fresh.log
echo "Begin $mod $(date -R)" >"$out"
start=$(date +%s)
ret=0
LEAN_NUM_THREADS=2 leanchecker --fresh -v "$mod" >>"$out" 2>&1 || ret=$?
echo "End $mod $(date -R) exit=$ret seconds=$(($(date +%s)-start))" >>"$out"
tail -12 "$out"
exit "$ret"
