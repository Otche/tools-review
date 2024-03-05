# Command

#### ls -i to display file with inode id

```
ls -i
```

# Manging disque partition

#### Use df commande to diplay free space in kb

```
df -k
```

# System main directories

[main directories](https://www.tutorialspoint.com/unix/unix-file-system.htm)

# Sytem managing

#### Show disk space usage in kilobytes

```
df -k
```

#### Disk usage command

```
du /etc
```

#### Mounting the File System

- Mounting

  ```
    $ mount
    $ mount -t iso9660 /dev/cdrom /mnt/cdrom

  ```

- Unmounting

  ```
    $ umount /dev/cdrom

  ```

#### User and Group Quotas

- quota : Displays disk usage and limits for a user of group

- edquota : This is a quota editor. Users or Groups quota can be edited using this command

- quotacheck : Scans a filesystem for disk usage, creates, checks and repairs quota files

- setquota : This is a command line quota editor

- quotaon : This announces to the system that disk quotas should be enabled on one or more filesystems
- quotaoff :This announces to the system that disk quotas should be disabled for one or more filesystems

- repquota : This prints a summary of the disc usage and quotas for the specified file systems

#### User Administration

- Consulting [Link](https://www.tutorialspoint.com/unix/unix-user-administration.htm)
- File holder :
  - /etc/passwd − Keeps the user account and password information. This file holds the majority of information about accounts on the Unix system.
  - /etc/shadow − Holds the encrypted password of the corresponding account. Not all the systems support this file.
  - /etc/group − This file contains the group information for each account.
  - /etc/gshadow − This file contains secure group account information.
- Managing User / groups :
  - useradd : Adds accounts to the system
  - usermod : Modifies account attributes
  - userdel : Deletes accounts from the system
  - groupadd : Adds groups to the system
  - groupmod : Modifies group attributes
  - groupdel : Removes groups from the system

# Unix / Linux - System Performance

- Ressources :

  - CPU
  - Memory
  - Disk space
  - Communications lines
  - I/O Time
  - Network Time
  - Applications programs

- User State CPU : The actual amount of time the CPU spends running the users’ program in the user state. It includes the time spent executing library calls, but does not include the time spent in the kernel on its behalf
- System State CPU : This is the amount of time the CPU spends in the system state on behalf of this program. All I/O routines require kernel services. The programmer can affect this value by blocking I/O transfers
- I/O Time and Network Time : This is the amount of time spent moving data and servicing I/O requests
- Virtual Memory Performance : This includes context switching and swapping
- Application Program : Time spent running other programs - when the system is not servicing this application because another application currently has the CPU

# Command & Description

- nice/renice : Runs a program with modified scheduling priority
- netstat : Prints network connections, routing tables, interface statistics, masquerade connections, and multicast memberships
- time :Helps time a simple command or give resource usage
- uptime : This is System Load Average
- ps : Reports a snapshot of the current processes
- vmstat : Reports virtual memory statistics
- gprof : Displays call graph profile data
- prof :Facilitates Process Profiling
- top : Displays system tasks

# Log system

- Unix syslog is a host-configurable, uniform system logging facility. The system uses a centralized system logging process that runs the program `/etc/syslogd` or `/etc/syslog`.
- The operation of the system logger is quite straightforward. Programs send their log entries to syslogd, which consults the configuration file `/etc/syslogd.conf` or `/etc/syslog` and, when a match is found, writes the log message to the desired log file.

#### Log structure

- Facility : The identifier used to describe the application or process that submitted the log message. For example, mail, kernel, and ftp.
- Priority An indicator of the importance of the message. Levels are defined within syslog as guidelines, from debugging information to critical events.
- Selector : A combination of one or more facilities and levels. When an incoming event matches a selector, an action is performed.
- Action : What happens to an incoming message that matches a selector — Actions can write the message to a log file, echo the message to a console or other device, write the message to a logged in user, or send the message along to another syslog server.

#### Syslog Facilities

- auth : Activity related to requesting name and password (getty, su, login)
- authpriv : Same as auth but logged to a file that can only be read by selected users
- console : Used to capture messages that are generally directed to the system console
- cron : Messages from the cron system scheduler
- daemon : System daemon catch-all
- ftp : Messages relating to the ftp daemon
- kern : Kernel messages
- local0.local7 : Local facilities defined per site
- lpr : Messages from the line printing system
- mail : Messages relating to the mail system
- mark : Pseudo-event used to generate timestamps in log files
- news : Messages relating to network news protocol (nntp)
- ntp : Messages relating to network time protocol
- user : Regular user processes
- uucp : UUCP subsystem

#### Syslog Priorities

- emerg : Emergency condition, such as an imminent system crash, usually broadcast to all users
- alert : Condition that should be corrected immediately, such as a corrupted system database
- crit : Critical condition, such as a hardware error
- err : Ordinary error
- Warning : Warning
- notice : Condition that is not an error, but possibly should be handled in a special way
- info : Informational message
- debug : Messages that are used when debugging programs
- none : Pseudo level used to specify not to log messages

#### The logger Command

Unix provides the logger command, which is an extremely useful command to deal with system logging. The logger command sends logging messages to the syslogd daemon, and consequently provokes system logging.

This means we can check from the command line at any time the syslogd daemon and its configuration. The logger command provides a method for adding one-line entries to the system log file from the command line.

`logger [-i] [-f file] [-p priority] [-t tag] [message]...`

- `-f filename` : Uses the contents of file filename as the message to log.
- `-i`: Logs the process ID of the logger process with each line.
- `-p priority`: Enters the message with the specified priority (specified selector entry); the message priority can be specified numerically, or as a facility.priority pair. The default priority is user.notice.
- `-t tag` : Marks each line added to the log with the specified tag.
- `message`: The string arguments whose contents are concatenated together in the specified order, separated by the space.

#### Log Rotation

Log files have the propensity to grow very fast and consume large amounts of disk space. To enable log rotations, most distributions use tools such as newsyslog or logrotate.
These tools should be called on a frequent time interval using the cron daemon. Check the man pages for newsyslog or logrotate for more details.

#### Important Log Locations

All the system applications create their log files in `/var/log` and its sub-directories. Here are few important applications and their corresponding log directories −

- httpd : `/var/log/httpd`
- samba : `/var/log/samba`
- cron : `/var/log/`
- mail : `/var/log/`
- mysql : `/var/log/`

# Signals traps

- SIGHUP : Signal Number 1 , Hang up detected on controlling terminal or death of controlling process
- SIGINT : Signal Number 2 , Issued if the user sends an interrupt signal (Ctrl + C)
- SIGQUIT : Signal Number 3 , Issued if the user sends a quit signal (Ctrl + D)
- SIGFPE : Signal Number 8 , Issued if an illegal mathematical operation is attempted
- SIGKILL : Signal Number 9 , If a process gets this signal it must quit immediately and will not perform any clean-up operations
- SIGALRM : Signal Number 14, Alarm clock signal (used for timers)
- SIGTERM : Signal Number 15, Software termination signal (sent by kill by default)
- `$ kill -l` : all signal

#### Sending Signals

- There are several methods of delivering signals to a program or script. One of the most common is for a user to type CONTROL-C or the INTERRUPT key while a script is executing.
- When you press the Ctrl+C key, a SIGINT is sent to the script and as per defined default action script terminates.
- The other common method for delivering signals is to use the kill command, the syntax of which is as follows − ` kill -signal pid`
- Here signal is either the number or name of the signal to deliver and pid is the process ID that the signal should be sent to. For Example − `kill -1 1001`
- The above command sends the HUP or hang-up signal to the program that is running with process ID 1001. To send a kill signal to the same process, use the following command − `kill -9 1001`

#### Trapping Signals

- When you press the Ctrl+C or Break key at your terminal during execution of a shell program, normally that program is immediately terminated, and your command prompt returns. This may not always be desirable. For instance, you may end up leaving a bunch of temporary files that won't get cleaned up.
- rapping these signals is quite easy, and the trap command has the following syntax − `trap commands signals`
- Cleaning Up Temporary Files : As an example of the trap command, the following shows how you can remove some files and then exit if someone tries to abort the program from the terminal − `trap "rm -f $WORKDIR/work1$$ $WORKDIR/dataout$$; exit" 2`

# Unix / Linux - Useful Commands

#### Compressed Files

- compress : Compresses files
- gunzip : Helps uncompress gzipped files
- gzip : GNU alternative compression method
- uncompress : Helps uncompress files
- unzip : List, test and extract compressed files in a ZIP archive
- zcat : Cat a compressed file
- zcmp : Compares compressed files
- zdiff : Compares compressed files
- zmore : File perusal filter for crt viewing of compressed text

#### Getting Information

- apropos : Locates commands by keyword lookup
- info : Displays command information pages online
- man : Displays manual pages online
- whatis : Searches the whatis database for complete words
- yelp : GNOME help viewer

#### Network Communication

- ftp : File transfer program
- rcp : Remote file copy
- rlogin : Remote login to a Unix host
- rsh : Remote shell
- tftp : Trivial file transfer program
- telnet : Makes terminal connection to another host
- ssh : Secures shell terminal or command connection
- scp : Secures shell remote file copy
- sftp : Secures shell file transfer program

#### Messages between Users

- evolution : GUI mail handling tool on Linux
- mail : Simple send or read mail program
- mesg : Permits or denies messages
- parcel : Sends files to another user
- pine : Vdu-based mail utility
- talk : Talks to another user
- write : Writes message to another user

# Architecture

[link](https://www.tutorialspoint.com/unix/unix-quick-guide.htm)

# Utilities function

- abs : Absolute value
- log : Natural logarithm
- acos : Arc cosine
- sin : Sine
- asin : Arc sine
- sinh : Hyperbolic sine
- cos : Cosine
- sqrt : Square root
- cosh : Hyperbolic cosine
- tan :Tangent
- exp : Exponential function
- tanh : Hyperbolic tangent
- int : Integer part of floating-point number
