#!/bin/bash  
NAME[0]="Amine"
NAME[1]="Madjid"
NAME[2]="Lyes"
echo ${NAME[@]}
for item in ${NAME[@]}
do
	echo "$item"
done
declare -a arr=("test1" "test2" "test3")
echo ${arr[*]}
echo ${!arr[@]}
