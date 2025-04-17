# Production notes

Build is made with kibot:
https://kibot.readthedocs.io/en/master/index.html

pip install --no-compile kibot
--no-compile is important
Latest kicad in fedora repo now.
Install kicad from copr not flatpack to access the python libs
used oplugin manager in main gui to install interactive html bom
sudo dnf install librsvg2-tools-2.57.0



## Run locally
``` bash 
tools/run_kibot.sh bfp2 output

```