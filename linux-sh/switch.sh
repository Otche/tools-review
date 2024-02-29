#!/bin/sh
read myvar

case $myvar in
	"test")
		echo "myvar is equal to test"
		;;
	"test1")
		echo "myvar is equal to test1"
		;;
	*)
		echo "other cases"
		;;
esac
