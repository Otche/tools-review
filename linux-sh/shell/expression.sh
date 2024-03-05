#!/bin/sh

# to use \n we must use -e of echo
a=10
echo  "Value of a is $a \n"

DATE=`date`
echo "Date is $DATE"

USERS=`who | wc -l`
echo "Logged in user are $USERS"

UP=`date ; uptime`
echo "Uptime is $UP"

echo "///////////////////////////////////////////////////////"
echo ${var:-"Variable is not set"}
echo "1 - Value of var is ${var}"
echo "===================================="
echo ${var:="Variable is not set"}
echo "2 - Value of var is ${var}"
echo "===================================="
unset var
echo ${var:+"This is default value"}
echo "3 - Value of var is $var"
echo "===================================="
var="Prefix"
echo ${var:+"This is default value"}
echo "4 - Value of var is $var"
echo "===================================="
echo ${var:?"Print this message"}
echo "5 - Value of var is ${var}"
echo "===================================="
echo ${test:?"Print this message"}
echo "5 - Value of var is ${test}"
