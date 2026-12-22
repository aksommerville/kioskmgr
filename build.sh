#!/bin/sh

while read GROUP PNAME ; do
  if [ -z "$PNAME" ] ; then
    continue
  fi

  # Opportunity to filter on GROUP, eg if you don't want romassist.
  #if [ "$GROUP" = romassist ] ; then
  #  continue
  #fi
  
  make -C../$PNAME $1 || exit 1
done <projects
