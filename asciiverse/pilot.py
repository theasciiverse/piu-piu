#!/usr/bin/env python3
"""A simple pilot for the preview recording: reads the tmux pane, lines the
helicopter's gun up with the nearest alien ahead and keeps firing, the way
a player holds the trigger. Usage: pilot.py SOCKET TARGET SECONDS"""
import re, subprocess, sys, time

sock, target, secs = sys.argv[1], sys.argv[2], float(sys.argv[3])
ALIEN = re.compile(r"\((?: o |o  |  o)\)")

def screen():
    r = subprocess.run(["tmux", "-L", sock, "capture-pane", "-p", "-t", target],
                       capture_output=True, text=True)
    return r.stdout.splitlines() if r.returncode == 0 else None

def keys(*k):
    subprocess.run(["tmux", "-L", sock, "send-keys", "-t", target, *k],
                   capture_output=True)

end = time.time() + secs
while time.time() < end:
    rows = screen()
    if rows is None:
        break
    gun = next((y for y, l in enumerate(rows) if "]─" in l), None)
    if gun is None:
        time.sleep(0.1); continue
    hx = rows[gun].index("]─")
    aliens = [(m.start() + 2, y) for y, l in enumerate(rows) for m in ALIEN.finditer(l)]
    ahead = sorted((x - hx, y) for x, y in aliens if x > hx + 2)
    if ahead:
        dy = ahead[0][1] - gun
        keys("s" if dy > 0 else "w" if dy < 0 else "p", "p")
    else:
        keys("d" if hx < 40 else "a")
    time.sleep(0.08)
