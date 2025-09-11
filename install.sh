#!/bin/bash

shellname=$(basename $SHELL)
if [ $shellname = bash ]
then
  dotfile=.bashrc
elif [ $shellname = zsh ]
then
  dotfile=.zshrc
fi

mkdir -p $HOME/bin
mkdir -p $HOME/etc

cp tascamutil $HOME/bin
chmod 0755 $HOME/bin/tascamutil
cp tascamutil.conf $HOME/etc
cp formatting.sh $HOME/bin

echo $PATH | grep $HOME/bin > /dev/null
if [ $? != 0 ]
then
  if [ ! -z $dotfile ]
  then
    echo "PATH=\$PATH:\$HOME/bin" >> $HOME/$dotfile
  else
    echo "WARNING: Shell not detected.  Not updating \$PATH."
  fi
fi