# Reproducing the animation

Run these commands from the repository root with Python 3.10+, Node.js and npm.

~~~sh
npm install --no-save --package-lock=false --ignore-scripts @napi-rs/canvas@1.2.1 gifenc@1.0.3
python3 -B media/source/frames.py > frames.jsonl
node media/source/render.cjs media/packing.gif < frames.jsonl
~~~

Each of the 132 triangular shapes has rational sides. [frames.py](frames.py) calls the same [exact comparison routine](../../tools/prefix_menu.py) as the command-line example. The renderer rounds coordinates for display, draws the discs in rank order, and adds a nine-frame placement sequence for the 3–4–5 triangle at the loop boundary. Coverage uses the unrounded display radii before conversion to pixels. Font substitution can change the rendered bytes. The animation provides illustrations only.
