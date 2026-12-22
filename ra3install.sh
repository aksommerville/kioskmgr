#!/bin/bash
# ra3install.sh
# Runs the ra3 server and installs every local game we find.

SERVER=localhost:2600

# Get launcher:1. If it exists assume it's native. If not, create it.
LAUNCHER=$(curl -s -XGET "http://$SERVER/api/launcher?launcherid=1")
if [ -z "$LAUNCHER" ] ; then
echo "Creating native launcher."
curl -s -XPUT "http://$SERVER/api/launcher" -d@- >/dev/null <<EOF
{
  "launcherid":1,
  "name":"native",
  "platform":"native",
  "cmd":"\$FILE \$COMMENT:args",
}
EOF
fi

# projname title exe genre pubtime scap comment
upload() {
# We don't have a sure-fire "Does this game exist?" call. Something to do, in ra4.
# I figure searching for the executable as text should be reliable enough.
ALREADY=$(curl -s -XPOST "http://$SERVER/api/query?detail=id&text=$(basename $3)")
if [ "$ALREADY" != "[]" ] ; then
  echo "$1: We already have it."
  return
else
  echo "$1: Not found. Installing."
fi
ID=$(curl -s -X PUT "http://$SERVER/api/game?detail=id" -d@- <<EOF
{
  "name":"$2",
  "path":"/home/$USER/proj/$1/$3",
  "genre":"$4",
  "pubtime":"$5",
  "author":"AK Sommerville",
  "rating":75,
  "platform":"native",
  "flags":"player1",
}
EOF
)
if [ -n "$7" ] ; then
curl -s -XPUT "http://$SERVER/api/comment" -d@- >/dev/null <<EOF
{
  "gameid":$ID,
  "k":"text",
  "v":"$7",
}
EOF
fi
if [ -n "$6" ] ; then
CENTURY="${GAMEID:0:-2}00"
if [ "$CENTURY" = 00 ] ; then
  CENTURY="0"
fi
TS=$(date +%Y%m%d%H%M%S)
mkdir -p "../ra3/data/blob/$CENTURY"
cp "/home/$USER/proj/$1/$6" "../ra3/data/blob/$CENTURY/$ID-scap-$TS.png"
fi
}

#----- Begin games list -----

upload all52 "All Fifty Two" out/all52-linux Adventure 2026 etc/itch-cover.png 'Collect all the cards!'
upload apothecary "Thirty Seconds Apothecary" out/apothecary-linux Racing 2025 etc/concept/itch-cover.png 'Ride a broom!'
upload bellacopia "Bellacopia Maleficia" out/bellacopia-linux Adventure 2027 etc/sketch/title_vines-256.png 'Dot challenges you to a minigames contest!'
upload cherteau "Cherteau" out/cherteau-linux Adventure 2025 etc/promo/itch-cover.png 'Escape the expensive castle!'
upload deadweight "Dead Weight" out/deadweight-linux Adventure 2025 etc/itch-cover.png 'Rescuing the Princess is easy! But what happens next?'
upload hummfu "Humm Fu" out/hummfu-linux Platformer 2025 etc/itch-cover.png 'The mighty hummingbird!'
upload iggle "Reddin Iggle" out/iggle-linux Platformer 2025 etc/promo/itch-cover.png 'Put all the things in their place.'
upload inversion "Inversion" out/inversion-linux Platformer 2026 etc/promo/itch-cover.png 'Dot messes with gravity.'
upload kabobblin "Goblin Kabobblin" out/kabobblin-linux Platformer 2025 etc/sketch/itch-cover.png 'Rescue the Princess, with just one arrow.'
upload kidnapped "Kidnapped" out/kidnapped-linux Adventure 2026 etc/itch-cover.png 'Who done it?'
upload kleptomania "Kleptomania" out/kleptomania-linux Platformer 2026 etc/itch-cover.png 'Raid the castle!'
upload licensetoilluse "License to Illuse" out/licensetoilluse-linux Platformer 2026 etc/sketch/itch-cover.png 'Scare your way into the enemy base!'
upload myscrypt "Mysteries of the Crypt" out/myscrypt-linux Adventure 2025 etc/itch-cover.png 'A witchy cryptography adventure!'
upload penance "Season of Penance" out/penance-linux Adventure 2024 etc/promo/itch-cover.png 'Dot joins a convent.'
upload presto "Presto Changeo" out/presto-linux Platformer 2025 etc/promo/itch-cover.png 'Explore 4 parallel universes.'
upload queenofclocks "Queen of Clocks" out/queenofclocks-linux Platformer 2025 etc/itch-cover.png 'Dot messes with time.'
upload spellingbee "Spelling Bee" out/spellingbee-linux Adventure 2024 etc/promo/itch-cover.png 'Fight monsters by spelling words at them!'
upload upsy-downsy "Upsy-Downsy" out/upsy-downsy-linux Platformer 2024 etc/promo-graphics/itch-cover.png 'Help the rabbit find his carrot.'
upload vexularg "Vexularg" out/vexularg-linux Platformer 2025 etc/itch-cover.png 'Make an offering he cant refuse!'
upload wishbone "When You Wish Upon A Bone" out/wishbone-linux Adventure 2025 etc/itch-cover.png 'Hunt a dragon with your trusty wishbone.'
upload xrm "XRM: Extreme Racing Machines" out/xrm-linux Racing 2026 etc/itch-cover.png 'Faster! Faster! Faster!'
upload younap "You Could Use A Nap" out/younap-linux Platformer 2026 etc/itch-cover.png 'Cats just want to be lazy.'
upload zennoniwa "Zen Garden" out/zennoniwa-linux Puzzle 2025 etc/itch-cover.png 'Create and corrupt plants.'
upload zerosigma "Dot\'s Wicked Garden" out/wicked_garden-linux Platformer 2025 etc/graphics/itch-cover.png 'Gather a balanced bouquet! Gather 5 of them!'

upload ctm "Campaign Trail of the Mummy" out/linux/ctm Adventure 2015 etc/screenshots/hello-hawaii.png 'Win the voters hearts and minds, or destroy them!'
upload fullmoon4 "Full Moon" out/linux/fullmoon Adventure 2023 etc/silhouette-600.png 'Kill the werewolf!'
upload ivand "One Day in the Life of Ivan Denisovich" out/native/ivand Arcade 2021 etc/banner-256x192.png 'Dig a hole and build a wall or you will be shot.'
#upload justbelow "Just Below the Surface" ...web only
upload lilsitter "Li\'l Sitter" out/linuxdefault/Sitter Arcade 2021 etc/screencap-cropped-256x256.png 'Carry kids to the goal.'
upload ninelives "Nine Lives" out/linux/ninelives Platformer 2025 etc/itch-cover.png 'We can afford to lose a few cats.'
upload opener "Opener of Cages" out/linux/opener Adventure 2025 etc/itch-cover.png 'Liberate the animals!'
upload plundersquad "Plunder Squad" out/linux-default/plundersquad Adventure 2018 etc/itch-cover.png 'Treasure hunt for up to 8 players.'
upload pokorc "Pocket Orchestra" out/native/pokorc Rhythm 2021 etc/screencap.png 'Tiny rhythm game.'
# sitter2009 ends up not installing because lilsitter's executable has the same name.
upload sitter2009 "Sitter (2009)" out/linuxsdl/sitter Arcade 2009 screencap-256.png 'Carry kids to the goal.'
#upload too-heavy "Too Heavy" ...web only
upload ttaq "Tag Team Adventure Quest" out/ttaq Adventure 2013 etc/cover-256x192.png 'Adventure for exactly 4 players.'
