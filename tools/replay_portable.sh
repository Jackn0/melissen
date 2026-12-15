set -eu
mod=$1
id=${mod//./-}
out=logs/$id-kernel.log
echo "Begin $mod $(date -R)" >"$out"
start=$(date +%s)
ret=0
case "$mod" in
 T.Tab9.C[0-9]*|T.Tab10.C[0-9]*|T.Fast10.C[0-9]*)
  python3 -Bu tools/ordered_batches.py "$mod" >>"$out" 2>&1 || ret=$? ;;
 T.QuadW2|T.FiveP1[1-9]|T.FiveP23|T.Sector[1-3])
  python3 -Bu tools/check_groups.py "$mod" >>"$out" 2>&1 || ret=$? ;;
 *)
  LEAN_NUM_THREADS=${REPLAY_JOBS:-2} leanchecker -v "$mod" >>"$out" 2>&1 || ret=$? ;;
esac
echo "End $mod $(date -R) exit=$ret seconds=$(($(date +%s)-start))" >>"$out"
tail -8 "$out"
exit "$ret"
