# Redirection

```
who > ./output/users.txt

echo line 1 > ./output/output1.txt

```

#### Append to file

```
echo line 2 >> ./output/output1.txt
```

#### Word Compte : wc

```
wc -l output/users.txt
wc -l < output/users.txt

wc -l << EOF
This is a simple lookup program
for good (and bad) restaurants
in Cape Town.
EOF
```

#### Execute the commande without output

```
command > /dev/null

ls ~ > output/root_dir_contents.txt
```

#### Redirect error

```
mkdir '' 2> output/mkdir_log.txt

echo Written to a new file > output/data.txt
echo Appended content to an existing file >> output/data.txt

find '' 2> output/stderr_log.txt
wc '' 2>> output/stderr_log.txt
```

#### Find and pipe

```
find /var lib | grep deb
```

#### Redirect the output on the file and display it on terminal

```
wc /etc/magic | tee output/magic_count.txt
```

#### Show size memory

```
free -h | grep change | awk '{print $2}'
```

# Sed : Stream EDitor

## Delete

#### Delete all lines

```
cat /etc/passwd | sed 'd'
sed -e 'd' /etc/passwd
```

#### Count line : options 'w' for word and 'c' for chars

```
cat /etc/passwd | wc -l
```

#### More for displayin pagination

```
more commande.txt
```

#### Delete 48 line in the stream and display

```
cat /etc/passwd | sed '48d' | more
```

#### Delete line 5 to 20 in the stream and display

```
cat /etc/passwd | sed '5,20d' | more
```

#### Delete line from 5 and next 40 line and display

```
cat /etc/passwd | sed '5,+40d' | more
```

#### Delete all exept 2 to 5

```
cat /etc/passwd | sed '2,5!d' | more
```

#### Delete the 5 line and save next 2 lines and delete the 8 line .....

```
cat /etc/passwd | sed '5~2d' | wc -l
```

## Past

#### Add the 3 first line in begin of stream

```
cat /etc/passwd | sed '1,3p' | more
```

## Substitution

#### Only first occurence substitution for each line

```
cat /etc/passwd | sed '1,3!d' | sed 's/root/amine/'
```

#### all occurence substitution

```
cat /etc/passwd | sed '1,3!d' | sed 's/root/amine/g'
```

#### Only seconde occurence substitution for each line

```
cat /etc/passwd | sed '1,3!d' | sed 's/root/amine/2'
```

#### Use alternative separator

```
 cat /etc/passwd | sed '1,3!d' | sed 's:/bin:test:g'
```

#### Subtitition only on line 5

```
cat /etc/passwd | sed '1,5!d' | sed '4s/bin/test/g'
```

#### Subtitition from line 3 to 5 uncluded

```
cat /etc/passwd | sed '1,5!d' | sed '4s/bin/test/g'
```

# Print line Matching

```
cat /etc/passwd | sed '1,6!d' | sed -n '/root/p'
```

# Delete

#### Delete line containing word

```
cat /etc/passwd | sed '1,6!d' | sed '/root/d'
```

# Regexp

#### Matching line begin by "root"

```
cat /etc/passwd | sed '1,6!d' | sed -n '/^root/p'
```

#### Matching line begin by "root"

```
cat /etc/passwd | sed '1,6!d' | sed -n '/^root/p'
```

#### All rules of regexp is available

Link [tutorial point](https://www.tutorialspoint.com/unix/unix-regular-expressions.htm).

#### Using class of chars

- print char containing \[1-number]-root

  ```
  cat /etc/passwd | sed -n '/[[:digit:]]-root/p'
  ```

- other class char :
  - \[[:alnum:]] : alpha numeric
  - \[[:alpha:]] : alphabetic
  - \[[:blank:]] : white char .....
  - Others [tutorial point](https://www.tutorialspoint.com/unix/unix-regular-expressions.htm).

# Aampersand Referencing (&)

#### Replacing 3 first digit by '(3-first-digits)'

```
sed -e 's/^[[:digit:]][[:digit:]][[:digit:]]/(&)/g' ./input/phones.txt
```

#### can use \1 \2 ... to refer match pattern to replace it

```
cat ./input/phones1.txt | sed 's/\(._)\)\(._-\)\(.\*$\)/Area code: \1 Second: \2 Third: \3/'
```

# Using Multiple sed Commands

#### Can use -e to apply multiple commande in one line

```
sed -e 's/^[[:digit:]]\{3\}/(&)/g'  -e 's/)[[:digit:]]\{3\}/&-/g' ./input/phones.txt
```

# AWK : Alfred 'A'ho, Peter 'W'einberger, and Brian 'K'ernighan.

#### Find the program localisation

```
which awk
```

#### Test AWK command

```
awk '{print}' ./input/marks.txt
```

```
awk 'BEGIN{printf "Sr No\tName\tSub\tMarks\n"} {print}' ./input/marks.txt
```

#### Using file

```
awk -f ./awk/command.awk ./input/marks.txt
```

#### Using var expression

```
 awk -v name=Jerry 'BEGIN{printf "Name = %s\n", name}'
```

#### BEGIN/END

- BEGIN {}: block executed once in the begin
- {}: executed for each line
- END {}: block executed once in the end

# GREP : Global Regular Expression Print

#### Find chars

- without white space

```
grep nix ./input/file.txt
```

- with white space

```
grep 'hello world' ./input/file.txt
```

- print line number

```
grep -n nix ./input/file.txt
```

- wihtout case sansitive

```
grep -i os ./input/file.txt
```

```
grep -i 'hello world' ./input/file.txt
```

- with pipe

```
cat ./input/file.txt | grep os
```

#### we can use any regexp with grep

```
grep x$ ./input/file.txt
```

```
grep -E 'x$|^u' ./input/file.txt
```

# Sytem managing

#### Show disk space usage in kilobytes

```
df -k
```

#### Disk usage command

```
du /etc
```
