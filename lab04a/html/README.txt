'Main.html' is the primary exported page. 

Other html files are provided for helper function files used by 'Main.m'. 

These html files are generated from MATLAB, with some minor styling-adjustments made in post. 

————————————————————————————————————————————————————————————————————————————————

To run the post-processing script: 

After exporting/generating the html files, run the 'post.py' script (`uv run post.py`) **in this directory**. 

The 'exportall.m' function in the main directory will automate html generation as well as calling 'post.py', but this requires `uv` to be installed and on the system path in MATLAB's environment. This can be set manually via the `setenv` function in MATLAB, perhaps automatically in the MATLAB 'startup.m' file. 

