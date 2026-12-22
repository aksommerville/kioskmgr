#!/bin/bash

# pullroms.sh
# Run on the target host to copy ROM files from an existing host.
# Only transfers the files, no metadata.

SOURCEHOST=192.168.1.82
SOURCEUSER=andy

# Other platforms on my Nuc: atari5200 c64 coleco gen32x genesis lynx n64 scv
# Genesis and N64 together are about 3 GB, and we don't currently emulate either, so they're worth skipping.
# 5200, C64, Lynx, and SCV are small enough not to matter. I choose not to copy, because they aren't emulated yet.
# These 6 platforms total about 1.5 GB.
PLATFORMS="atari2600 atari7800 gameboy nes pico8 snes"

#----------------------------------------------------------------
# First, scp all the roms.
# If the first PLATFORMS directory exists, assume we already have everything.
#TODO Bit of a nuisance here, that you have to enter your password for each platform.
# Maybe it would be better to just scp the whole thing, gigabytes of unusable roms and all.

if ! [ -d "${PLATFORMS%% *}" ] ; then
  mkdir -p ~/rom || exit 1
  for PLATFORM in $PLATFORMS ; do
    scp -r $SOURCEUSER@$SOURCEHOST:/home/andy/rom/$PLATFORM ~/rom/$PLATFORM || exit 1
  done
fi

