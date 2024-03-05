#!/bin/bash 

toAbsolutePath(){
    echo $1
    match=$(echo $1| grep -Eo '../' |  grep -Ec '../')
    echo $match
    return 1
}

toAbsolutePath ../../test
echo $?



# v=$(ls)
# echo "$v"
# echo "name of the file : $0"

# f=$(realpath < dirname $0)

# echo "$f"
