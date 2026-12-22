#!/bin/sh
# pullall.sh: Clones or pulls each repo.

while read GROUP PNAME ; do
  if [ -z "$PNAME" ] ; then
    continue
  fi

  # Opportunity to filter on GROUP, eg if you don't want romassist.
  #if [ "$GROUP" = romassist ] ; then
  #  continue
  #fi
  
  if ! [ -e ../$PNAME ] ; then
    echo "$PNAME: Cloning."
    git clone --depth=1 https://github.com/aksommerville/$PNAME ../$PNAME || exit 1
  else
    echo "$PNAME: Pulling."
    cd ../$PNAME
    git pull || exit 1
    cd ../kioskmgr
  fi

done <projects
