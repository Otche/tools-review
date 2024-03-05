#!/bin/bash  
val=`expr 2 + 2`
echo "TOTAL: $val"

val=`expr 5 % 2`
echo "Modulu: $val"

if [ "$1" ]
then
	echo "$1"
else
	echo "DEFAULT"
fi

val="$#"
echo "argument length : $val"

for i in "$@"
do
	echo "$i"
done

val="$*"
echo "argument with $* : $val" 

if [ $# = 3 ]
then
	echo "the number of args is equal to 3"
else
	echo "the number of argument is not equal to 3"
fi

if [ $# -eq 3 ]
then
	echo "using -eq nbr of args is eq to 3"
else
	echo "using -eq nbr of args is not eq to 3"
fi

if [ $# -ne 4 ]
then
	echo "the number of argument is not equal to 4"
else
	echo "the number of argument is equal to 4"
fi

if [ $# -gt 3 ]
then
	echo "the number of args is great then 3"
else 
	echo "the number of args is not great then 3"
fi

if [ $# -lt 2 ]
then 
	echo "the nbr of args is less then 2"
else
	echo "the nbr of args is not less then 2"
fi

if [ $# -le 4 ]
then 
	echo "the nbr of args is less or equal 4" 
else
	echo "the nbr of args is not less or equal 4"
fi

if [ $# -ge 3 ]
then
	echo "the nbr of args is great or equal to 3"
else
	echo "the nbr of args is not great or equal to 3"
fi

read myvar

if [[ !  "$myvar" = "test"  ]] 
then
	echo "$myvar is not equal to test"
else 
	echo "$myvar is equal to test"
fi

if [ $# -ge 3 -o "$myvar" = "test" ]
then 
	echo "$myvar is equal to test or args great or equal to 3"
else 
	echo "not ==> $myvar is equal to test or args great or equal to 3"
fi



if [ $# -ge 3 -a "$myvar" = "test" ]
then
	echo "$myvar is equal to test and args great or equal to 3"
else

	echo "not ==> $myvar is equal to test and  args great or equal to 3"
fi

if [ -z "$myvar" ]
then
	echo "$myvar is zero string"
fi

if [ -n "$myvar" ]
then
	echo "$myvar is not zero string"
fi

myfile=./begin.sh

if [ -f "$myfile" ] 
then
	echo "file exist"
fi

myfile=./begin1.sh

if [[ ! -f "$myfile" ]]]
then
	echo "file not exist"
fi
