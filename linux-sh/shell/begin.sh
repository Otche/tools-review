#!/bin/sh
echo "What is your name?"
read PERSO
noow=$(date)
echo "$noow : Hello $PERSO!"
mypw=$(pwd)
echo "$mypw"
echo "process id : $$" 
echo "name of the file : $0"
echo "name of the first argument : $1"
echo "number of args : $# "
echo "arges with doll* : $*"
echo "args with doll@ : $@" 
echo "the exit status of last executed command : $?"
echo "the PID of the last command : $!"
