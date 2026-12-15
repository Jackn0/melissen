"""Execute a bounded local child using the UTC research deadline."""
import datetime, os,signal,subprocess,sys
stop=datetime.datetime(2026,12,13,14,17,tzinfo=datetime.timezone.utc)
timeout=min(float(sys.argv[1]), (stop-datetime.datetime.now(datetime.timezone.utc)).total_seconds())
assert timeout>0
p=subprocess.Popen(sys.argv[2:],start_new_session=True)
try: sys.exit(p.wait(timeout=timeout))
except subprocess.TimeoutExpired:
 os.killpg(p.pid,signal.SIGKILL);p.wait();sys.exit(124)
