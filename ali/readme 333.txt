LINUX COMMANDS - BEGINNER-FRIENDLY EXPLANATIONS
================================================

This reference combines the commands and shell features in the supplied
IntroToLinux notes. Examples are reusable patterns; replace example names
such as file.txt, username, and folder with your own values.

HOW TO READ COMMANDS
--------------------
command       The program or shell instruction.
-option       A switch that changes what a command does.
argument      A file, folder, name, or value a command acts on.
|             Send one command's output into the next command.
>             Send output to a file, replacing its old contents.
>>            Append output to the end of a file.
<             Give a command input from a file.
;             Run the next command regardless of previous success.
&&            Run the next command only if the previous one succeeded.
||            Run the next command only if the previous one failed.

QUICK EXAMPLES
--------------
grep "word" file.txt
  grep searches; "word" is the text to find; file.txt is the input file.
grep -v "word" file.txt
  -v reverses the match: show lines that do NOT contain the match.
grep -i "word" file.txt
  -i ignores uppercase/lowercase differences (case-insensitive).
grep -in "word" file.txt
  -i ignores case; -n displays matching line numbers.
head -n 5 file.txt
  Show the first five lines. "head -5 file.txt" is a shorter equivalent.
  "cat file.txt | head -n 5" also works; "cat head -5" is not the syntax.


1. NAVIGATION AND FILE MANAGEMENT
=================================
pwd
  Print the current directory path.
  Full command: pwd

cd PATH
  Change directory. cd .. goes up one level; cd / goes to root; cd ~ or
  plain cd goes home; cd - returns to the previous directory.
  Full command: cd ~/Documents

ls
  List directory contents. -l detailed; -a include hidden; -h readable
  sizes; -R recursive; -i inode; -d show directory itself; -t sort by time;
  -r reverse; -S sort by size; -F mark file types.
  Full command: ls -lah

touch FILE
  Create an empty file or update its timestamp. Can take several filenames.
  Full command: touch file1.txt file2.txt

mkdir DIR
  Create a directory; -p creates missing parent directories; -v reports it.
  Full command: mkdir -p project/src

cp SOURCE DEST
  Copy files; -r copies directories; -i asks before overwrite; -v reports.
  Full command: cp -r project project-backup

mv OLD NEW
  Move or rename a file or directory; -i asks before overwrite.
  Full command: mv report.txt final-report.txt

rm FILE
  Remove files; -i asks; -r removes directories recursively; -f forces.
  CAUTION: rm -rf can permanently delete many files. Verify paths first.
  Full command: rm -i filename.txt

rmdir DIR
  Remove an empty directory only.
  Full command: rmdir empty_directory

file NAME
  Identify the type/content of a file.
  Full command: file unknown_file

stat NAME
  Show metadata such as size, permissions, owner, and timestamps.
  Full command: stat filename.txt

tree DIR
  Display files as a directory tree, if installed.
  Full command: tree project/

diff A B
  Show differences between two files; -r compares directory trees.
  Full command: diff -r project/ restored/project/


2. READING FILES AND HELP
=========================
cat FILE
  Print file contents; can print multiple files. -n number lines; -A show
  hidden characters; -s squeeze repeated blank lines.
  Full command: cat -n filename.txt

head FILE
  Show first ten lines by default; -n N (or -N) selects N lines; -c N
  selects N bytes.
  Full command: head -n 5 file.txt

tail FILE
  Show last ten lines; -n N selects lines; -n +N starts at line N; -f
  follows new lines as they are added.
  Full command: tail -f /var/log/syslog

tac FILE
  Print lines in reverse order.
  Full command: tac filename.txt

less FILE / more FILE
  Read a file a page at a time; less is more capable. Press q to quit.
  Full command: less filename.txt

man COMMAND
  Open a manual; -k searches descriptions; a section number selects a
  manual section.
  Full command: man ls

COMMAND --help
  Show short usage information, when supported.
  Full command: grep --help

info COMMAND
  Open Info documentation, if available.
  Full command: info ls

whatis COMMAND
  Show a one-line manual description.
  Full command: whatis grep

apropos WORD / man -k WORD
  Search manual-page names and descriptions.
  Full command: apropos "list directory"


3. USERS, SHELL, VARIABLES, AND HISTORY
=======================================
who / who am i / whoami / w
  who lists logged-in users; who am i shows login session details;
  whoami prints the current effective user; w also shows their activity.
  Full command: whoami

last
  Show recent logins; -n limits the number of entries.
  Full command: last -n 20

id [USER] / groups [USER]
  id shows numeric user/group IDs and memberships; groups lists groups.
  Full command: id alice

env / printenv
  Show exported environment variables; printenv NAME prints one value.
  Full command: printenv HOME

set
  In Bash, show shell variables/functions and manage shell options.
  Full command: set

echo "$NAME"
  Print a variable. Common variables: HOME, USER, PATH, PWD, SHELL, PS1.
  Full command: echo "$HOME"

NAME="value"
  Assign a shell variable; no spaces around =; quote text containing spaces.
  Full command: NAME="Linux Student"

export NAME=value
  Export a variable so child programs can use it.
  Full command: export EDITOR=nano

source FILE / . FILE
  Run file commands in the current shell; often reloads ~/.bashrc.
  Full command: source ~/.bashrc

history
  Show commands previously typed; history N limits results; history -c
  clears in-memory history.
  Full command: history | tail -n 5

which NAME
  Find the executable used for a command; not ideal for all shell builtins.
  Full command: which python3

type NAME
  Explain whether a name is an alias, builtin, function, or executable;
  -a shows all matches; -t prints the type.
  Full command: type -a echo

command -v NAME
  Check if a command exists and show its path/type.
  Full command: command -v git

whereis NAME
  Find common locations for a program and its manual page.
  Full command: whereis ls

basename PATH / dirname PATH
  basename prints the last path component; dirname prints its parent path.
  Full command: basename /home/alice/report.txt

locate NAME
  Search a path database; -i ignores case; -n limits results; -e only
  lists existing paths. Database may need updatedb.
  Full command: locate -i readme

alias NAME='COMMAND' / unalias NAME
  Create a shortcut / remove one. unalias -a removes all current aliases.
  Full command: alias ll='ls -la'

echo $?
  Print previous command's exit status: 0 usually means success.
  Full command: grep "word" file.txt; echo $?

echo $$ / echo $!
  $$ is this shell's process ID; $! is last background process ID.
  Full command: sleep 10 & echo "$!"

${NAME:-default} / ${NAME:=default}
  :- uses a default if unset/empty; := also assigns that default.
  Full command: echo "${USER:-unknown}"

${#NAME} / ${NAME:START:LENGTH}
  ${#NAME} is character count; substring positions start at zero.
  Full command: echo ${VAR:0:5}

PATH
  Colon-separated directories searched for executable commands.
  Full command: export PATH="$HOME/bin:$PATH"


4. INPUT, OUTPUT, PIPES, AND JOBS
=================================
> FILE / >> FILE
  Redirect standard output to a file, replacing / appending to it.
  Full command: echo "New line" >> log.txt

2> FILE / 2>> FILE
  Redirect error output, replacing / appending to a file.
  Full command: ls /not-here 2> errors.txt

> FILE 2>&1 / &> FILE
  Send normal and error output to one file. &> is Bash shorthand.
  Full command: command > output.txt 2>&1

< FILE
  Read a command's input from a file.
  Full command: sort < unsorted.txt

|
  Pipe output from the command on the left into the command on the right.
  Full command: ls | wc -l

/dev/null
  Special destination that discards output.
  Full command: command > /dev/null 2>&1

<< WORD / <<< "TEXT"
  Here-document supplies multiple lines until WORD; here-string supplies
  one string as input.
  Full command: wc -w <<< "one two three"

tee FILE
  Copy input to screen and a file; -a appends.
  Full command: ls -l | tee listing.txt

mkfifo NAME
  Create a named pipe for inter-process communication.
  Full command: mkfifo mypipe

command & / jobs / fg %N / bg %N / wait
  & starts a background job; jobs lists jobs; fg/bg resume a job in the
  foreground/background; wait waits for background jobs to finish.
  Full command: sleep 30 &

kill PID
  Send a signal to the specified process; verify the process ID first.
  Full command: kill 12345

sleep TIME
  Pause for a duration such as 5 seconds or 2m.
  Full command: sleep 5

true / false
  Commands that return success / failure status without other work.
  Full command: true

set -o pipefail / ${PIPESTATUS[@]}
  pipefail makes a pipeline fail if any part fails; PIPESTATUS shows each
  pipeline command's status in Bash.
  Full command: set -o pipefail


5. TEXT SEARCH AND FILTERS
==========================
grep PATTERN FILE
  Print lines containing a match. -i ignore case; -v invert; -n line
  numbers; -c count matching lines; -m N stop after N matches; -r/-R
  search directories recursively; -l print filenames; -o only matched text;
  -w whole word; -A/-B/-C show following/preceding/context lines;
  -E extended patterns; -F literal patterns; -e add a search pattern.
  Full command: grep -in "error" logfile.txt

Patterns: ^text means line starts with text; text$ ends with text; ^$ is an
empty line; [0-9] matches a digit; [A-Z] an uppercase letter.
  Full command: grep -v '^#' config.txt

cut
  Select fields with -d delimiter and -f field numbers; -c selects character
  positions. In -f1-3 the dash means a range; -f2- means field 2 to end.
  Full command: cut -d: -f1,6 /etc/passwd

tr
  Translate or delete characters; -d deletes; -s squeezes repeats; -c
  complements the selected set.
  Full command: echo "$PATH" | tr ':' '\n'

wc
  Count lines (-l), words (-w), bytes (-c), characters (-m).
  Full command: wc -l file.txt

sort
  Sort lines; -r reverse; -n numeric; -f ignore case; -u unique output;
  -t delimiter; -k field; -h human-readable sizes.
  Full command: sort -t: -k3 -n /etc/passwd

uniq
  Combine adjacent repeated lines; sort first if duplicates may be apart.
  -c counts; -d duplicates only; -u unique-only lines.
  Full command: sort file.txt | uniq -c

comm A B
  Compare sorted files in three columns; -12 common lines, -23 only A,
  -13 only B.
  Full command: comm -12 sorted1.txt sorted2.txt

sed
  Text editing/filtering. s/old/new/ replaces once per line; /g replaces
  all; /i ignores case; -n suppresses default output; p prints; d deletes;
  -i edits in place; -i.bak makes backup; -e adds expressions; i/a insert
  or append text.
  Full command: sed -i.bak 's|/old/path|/new/path|g' file.txt

awk
  Process text by fields/patterns. $0 whole line; $1,$2 fields; -F sets
  separator; NR line number; END runs after input.
  Full command: awk -F, '{print $1, $3}' data.csv

xargs
  Turn input into command arguments; -n N limits items per run; -I{} uses
  a replacement marker; -0 accepts null-separated filenames safely.
  Full command: find . -type f -print0 | xargs -0 ls -l

seq
  Print a number sequence.
  Full command: seq 1 10

strings
  Print readable text inside binary files; -n sets minimum string length.
  Full command: strings -n 8 binaryfile

hexdump
  Display bytes; -C gives a readable hex-and-text layout.
  Full command: hexdump -C random.dat

yes
  Repeatedly print y or supplied text; often limited with head.
  Full command: yes | head -n 5


6. GLOBBING AND FILENAME PATTERNS
=================================
* matches any number of filename characters; ? matches one; [abc] matches
one character from a set; [0-9] a range; [!0-9] means not a digit.
  Full command: ls file[1-5].txt

{a,b} / {1..5}
  Brace expansion generates multiple names before the command runs.
  Full command: touch file{1..5}.txt

shopt -s extglob / shopt -s globstar
  Enable Bash extended glob patterns / recursive ** filename matching.
  Full command: shopt -s globstar


7. ARCHIVES, COMPRESSION, LINKS, STORAGE
========================================
tar
  -c create, -x extract, -t list, -f archive filename, -v verbose,
  -z gzip, -j bzip2, -J xz, -C destination, --exclude skip matching names.
  Full command: tar -czf archive.tar.gz folder/

gzip / gunzip
  Compress / decompress .gz files; -k keeps the original.
  Full command: gzip -k file.txt

bzip2 / bunzip2
  Compress / decompress .bz2 files; -k keeps the original.
  Full command: bzip2 -k file.txt

zip / unzip
  Create/extract ZIP files; zip -r includes folders; unzip -l lists,
  -t tests, -d selects destination.
  Full command: unzip archive.zip -d destination/

split
  Divide input into pieces; -b sets each part's size.
  Full command: tar -czf - folder/ | split -b 1G - archive.part_

ln / ln -s / readlink
  ln makes a hard link to the same file data; ln -s makes a symbolic path
  link; readlink prints a symbolic link's target.
  Full command: ln -s original.txt softlink.txt

df / du
  df reports filesystem space (-h readable, -i inode use); du estimates
  file/directory sizes (-s summary, -h readable).
  Full command: du -sh ~/Documents

lsblk
  List block storage devices; -f adds filesystem data; -o selects columns.
  Full command: lsblk -f

dd
  Copy raw data in blocks. if= input, of= output, bs= block size, count=
  blocks, status=progress shows progress. CAUTION: writing to the wrong
  device can destroy data; verify paths and device names.
  Full command: dd if=/dev/zero of=test.img bs=1M count=1 status=progress

pv / sync / time
  pv shows pipe progress if installed; sync flushes pending writes; time
  measures command duration.
  Full command: time ls -la /etc


8. SYSTEM INFORMATION AND NETWORK
=================================
date
  Show date/time; +FORMAT chooses output; -u UTC; -d parse a date;
  +%s prints Unix time.
  Full command: date "+%Y-%m-%d %H:%M:%S"

cal / ncal
  Display a calendar; cal accepts month/year or year; -3 shows nearby
  months. ncal is an alternate tool.
  Full command: cal 1 2024

uname
  Show OS/kernel information; -a all; -r kernel release; -m machine;
  -o operating system.
  Full command: uname -a

hostname / uptime
  hostname prints system name; hostname -I shows IP addresses on many
  systems. uptime shows running duration and load; -p friendly format.
  Full command: uptime -p

free
  Show memory and swap use; -h readable units; -m megabytes.
  Full command: free -h

ps
  Show processes; aux is a common detailed view; -e all processes;
  --sort=-%mem or --sort=-%cpu sorts by resource use.
  Full command: ps aux --sort=-%mem

top / htop
  Interactive live process monitors; htop may need separate installation.
  Full command: top

mount / column
  mount displays mounted filesystems; column -t formats output into a table.
  Full command: mount | column -t

ss / netstat
  Show network sockets; -t TCP, -u UDP, -l listening, -n numeric.
  netstat is older and may need installation.
  Full command: ss -tuln

ping
  Test network reachability; -c limits number of requests.
  Full command: ping -c 1 example.com

curl / wget
  curl transfers data with a URL; wget downloads files; wget -O selects
  the saved filename.
  Full command: wget -O newname.txt https://example.com/file.txt


9. USERS, GROUPS, AND PRIVILEGES
================================
sudo COMMAND
  Run a command with elevated privileges if permitted; sudo -u runs as a
  selected user; -i/-s start privileged shells; -l lists permitted commands.
  Full command: sudo apt update

su - USER
  Switch to a user's login environment; su - alone switches to root.
  Full command: su - alice

getent
  Query configured user/group databases.
  Full command: getent passwd alice

/etc/passwd, /etc/group, /etc/shadow
  Account records, group records, and protected password/account records.
  Shadow data is sensitive; do not share its output.
  Full command: cat /etc/passwd

useradd / adduser
  Create an account; -m home directory; -s login shell; -c description;
  -G supplementary groups.
  Full command: sudo useradd -m -s /bin/bash alice

passwd
  Set/change passwords; -l lock; -u unlock; -S status; -e expire.
  Full command: sudo passwd alice

chpasswd
  Read user:password pairs from input. Never put real passwords in shared
  command history or notes.
  Full command: echo "alice:temporary-password" | sudo chpasswd

usermod
  Modify users: -aG append supplementary groups; -c comment; -s shell;
  -L/-U lock/unlock; -l rename; -d home; -m move home; -g primary group;
  -e expiry.
  Full command: sudo usermod -aG developers alice

userdel
  Delete an account; -r also removes its home directory and mail spool.
  Full command: sudo userdel -r alice

groupadd / groupmod / groupdel
  Create / modify / remove a group. groupadd -g sets ID, -r system group;
  groupmod -n renames; -g changes ID.
  Full command: sudo groupadd developers

gpasswd
  Manage group administrators or member lists; -A sets admins; -M members.
  Full command: sudo gpasswd -A alice developers

chage
  Password aging: -l list; -M max age; -m min age; -W warning; -d last
  change; -E expiry date.
  Full command: sudo chage -l alice

faillock
  Inspect or reset account login failures on systems using this tool.
  Full command: sudo faillock --user alice

visudo
  Safely edit sudo rules; -f selects a file; -c checks configuration.
  Full command: sudo visudo -c

apt
  Debian/Ubuntu package manager: update package lists; install packages;
  search names; upgrade installed packages.
  Full command: sudo apt install plocate

systemctl
  Inspect/manage system services, with appropriate privileges.
  Full command: sudo systemctl status ssh

psql / mysql / node
  PostgreSQL client / MySQL client / run JavaScript with Node.js.
  Full command: sudo -u postgres psql


10. PERMISSIONS AND FINDING FILES
=================================
ls -l / ls -ld
  Detailed permissions, owner, group, size and date; -ld shows directory
  itself rather than contents.
  Full command: ls -ld directory/

chmod MODE FILE
  Change permissions. u=user, g=group, o=others, a=all; + add, - remove,
  = set exactly. Numeric bits: read=4, write=2, execute=1 for owner/group/
  others. 644 commonly means owner read/write, others read; 755 owner all,
  others read/execute; 600 private file; 700 private directory. -R recursive.
  Full command: chmod u=rwx,g=rx,o= script.sh

Special permission bits
  4000 SUID; 2000 SGID; 1000 sticky. SGID on a directory commonly makes
  new files inherit its group; sticky limits deleting others' files.
  Full command: chmod 2775 project/

chown OWNER[:GROUP] / chgrp GROUP
  Change owner/optional group, or group only; -R applies recursively.
  Full command: sudo chown -R alice:developers /opt/project/

umask
  Show/set permissions withheld from newly created files and directories;
  -S symbolic display.
  Full command: umask -S

find START [TESTS] [ACTIONS]
  Search a directory tree. Common tests: -name/-iname, -type f/d/l,
  -size, -mtime/-mmin/-atime, -user/-group, -perm, -empty, -executable,
  -readable, -writable, -links, -nouser, -nogroup, -maxdepth.
  Full command: find /home -type f -name "*.txt"

find -exec COMMAND {} \;
  Run command for each match; {} is replaced by the found path; + batches
  multiple paths. -delete removes matches; -ok asks before each action.
  Test searches before using destructive actions.
  Full command: find . -name "*.txt" -exec ls -l {} \;

find -o / ! / \( ... \)
  Combine tests: -o means OR; ! means NOT; parentheses group conditions.
  Full command: find . \( -name "*.txt" -o -name "*.log" \)

find -print0 | xargs -0
  Safely pass filenames that contain spaces or newlines.
  Full command: find . -type f -print0 | xargs -0 ls -l

updatedb
  Refresh the database used by locate; often requires sudo.
  Full command: sudo updatedb

getfacl / setfacl / getcap
  Read/change access-control lists; show file capabilities when supported.
  Full command: getfacl file.txt


11. SHELL SCRIPTING BUILDING BLOCKS
===================================
#!/bin/bash
  Shebang selecting Bash to run the script.
  Full command: #!/bin/bash

chmod +x SCRIPT; ./SCRIPT; bash SCRIPT
  Make executable and run as ./script; or run explicitly with Bash.
  Full command: chmod +x hello.sh

read / read -p
  Read typed input into a variable; -p displays a prompt.
  Full command: read -p "Name: " name

$0, $1, $2, $#, $@
  Script name; first/second arguments; argument count; all arguments.
  Use "$@" to pass arguments while keeping each one separate.
  Full command: echo "Script=$0 first=$1 count=$#"

$(COMMAND) / $((EXPRESSION))
  Substitute command output / calculate integer arithmetic.
  Full command: today=$(date +%F)

if / elif / else / fi
  Conditional blocks. Tests include -f file, -d directory, -e exists,
  -r readable, -w writable, -x executable, -z empty, -eq numeric equal,
  -lt less-than, = string equal, && AND, || OR, ! NOT.
  Full command: if [ -f "$1" ]; then echo "Found"; else echo "Missing"; fi

for / while / until
  Repeat for each item / while a condition succeeds / until it succeeds.
  Full command: for f in *.txt; do echo "$f"; done

case VALUE in ... esac
  Choose a block based on a value or pattern; ;; ends a case branch.
  Full command: case "$1" in -v) echo "Verbose";; *) echo "Other";; esac

break / continue
  Exit a loop / skip to its next iteration.
  Full command: if [ "$i" -eq 3 ]; then continue; fi

function / local / return
  Define reusable commands; local declares a function-local variable;
  return sets the function's exit status.
  Full command: greet() { echo "Hello, $1"; }

exit N / shift / getopts / trap
  exit ends a script with status; shift removes first argument; getopts
  parses short options; trap runs a handler on a signal/event.
  Full command: exit 1

set -euo pipefail
  Bash safety options: stop on command errors, unset variables, and failed
  pipeline parts. Understand effects on control flow before using.
  Full command: set -euo pipefail

printf FORMAT VALUES
  Print formatted text with predictable spacing.
  Full command: printf "%s: %d\n" "$name" "$count"

Quotes
  Single quotes keep text literal; double quotes still expand variables and
  command substitution; backslash escapes the next character.
  Full command: echo "Hello, $USER"


12. COMMON PIPELINES
====================
Count matching lines: grep selects matches; wc counts lines.
  Full command: grep "ERROR" logfile.txt | wc -l

Unique values and frequencies: sort groups repeated lines; uniq -c counts;
sort -nr sorts numbers descending.
  Full command: sort file.txt | uniq -c | sort -nr

Select matching users and count: grep selects; cut picks field; sort groups;
uniq -c counts.
  Full command: grep "bash" /etc/passwd | cut -d: -f1 | sort | uniq -c

Save output and show it: tee writes a copy to a file and forwards output.
  Full command: ls -la | tee listing.txt | wc -l

Separate command output/errors: > saves normal output; 2> saves errors.
  Full command: find / -name "*.txt" > found.txt 2> errors.txt

Largest folders: du measures; sort -hr orders human sizes descending;
head keeps the first results.
  Full command: du -sh */ | sort -hr | head -n 10

IMPORTANT
---------
Linux is case-sensitive. Quote paths containing spaces. Some commands are
optional or distribution-specific. sudo, userdel, chmod, rm, and dd can
change or damage a system; use only with permission and verify targets.


13. SIMPLE BASH SCRIPT TEMPLATES
================================

HOW TO CREATE AND RUN A SCRIPT
------------------------------
1. Save the script text in a file ending in .sh, for example hello.sh.
2. Make it executable: chmod +x hello.sh
3. Run it from its directory: ./hello.sh
   Or run it with Bash without changing its permissions: bash hello.sh

MINIMAL SCRIPT
--------------
  #!/bin/bash
  echo "Hello, world!"

Parts:
  #!/bin/bash = use Bash to run this file.
  echo = print text to the terminal.

Full command to run:
  ./hello.sh


SCRIPT WITH VARIABLES AND USER INPUT
------------------------------------
  #!/bin/bash
  read -p "What is your name? " name
  echo "Hello, $name!"

Parts:
  read = wait for the user to type a value.
  -p "..." = display a prompt before reading.
  name = variable that stores the answer.
  "$name" = insert that value into the message.

Full script:
  #!/bin/bash
  read -p "What is your name? " name
  echo "Hello, $name!"


SCRIPT THAT ACCEPTS ARGUMENTS
-----------------------------
  #!/bin/bash
  if [ "$#" -ne 1 ]; then
      echo "Usage: $0 <name>"
      exit 1
  fi
  echo "Hello, $1!"

Parts:
  $# = number of arguments given to the script.
  -ne 1 = is not equal to one.
  $0 = script name; $1 = first argument.
  exit 1 = stop and report an error status.

Full command to run:
  ./greet.sh Alice


SCRIPT THAT CHECKS A FILE
-------------------------
  #!/bin/bash
  file="$1"
  if [ -f "$file" ]; then
      echo "File exists: $file"
  else
      echo "File not found: $file"
      exit 1
  fi

Parts:
  "$1" = first argument supplied by the user.
  -f = test whether the path is a regular file.
  then = run these commands if the test is true.
  else = run these commands if the test is false.
  fi = end the if block.

Full command to run:
  ./check-file.sh notes.txt


SCRIPT THAT LOOPS OVER FILES
----------------------------
  #!/bin/bash
  for file in *.txt; do
      if [ -f "$file" ]; then
          echo "File: $file"
          wc -l "$file"
      fi
  done

Parts:
  *.txt = shell pattern matching all .txt names in the current folder.
  for ... in ... = repeat the block for every matching name.
  "$file" = quote the filename so spaces are handled safely.
  wc -l = count lines in the file.
  done = end the loop.

Full command to run:
  ./count-lines.sh


SCRIPT WITH A REUSABLE FUNCTION
-------------------------------
  #!/bin/bash
  greet() {
      echo "Hello, $1!"
  }
  greet "Linux student"

Parts:
  greet() = define a function named greet.
  "$1" inside the function = its first input value.
  greet "Linux student" = call the function with an argument.

Full script:
  #!/bin/bash
  greet() {
      echo "Hello, $1!"
  }
  greet "Linux student"


SCRIPT WITH A CASE MENU
-----------------------
  #!/bin/bash
  echo "1) Show date"
  echo "2) Show current user"
  read -p "Choose 1 or 2: " choice
  case "$choice" in
      1) date ;;
      2) whoami ;;
      *) echo "Invalid choice" ;;
  esac

Parts:
  case "$choice" in = compare the value with choices below.
  1) and 2) = match a particular value.
  *) = match anything else.
  ;; = end one choice; esac = end the case block.

Full command to run:
  ./menu.sh


SCRIPT WITH A SAFE BACKUP TEMPLATE
----------------------------------
This copies one file to a new name. It checks the input first and does not
delete or overwrite the original.

  #!/bin/bash
  if [ "$#" -ne 2 ]; then
      echo "Usage: $0 <source-file> <backup-file>"
      exit 1
  fi

  source_file="$1"
  backup_file="$2"

  if [ ! -f "$source_file" ]; then
      echo "Error: source file not found: $source_file"
      exit 1
  fi

  cp -i -- "$source_file" "$backup_file"
  echo "Backup copy created."

Parts:
  [ "$#" -ne 2 ] = require exactly two arguments.
  [ ! -f "$source_file" ] = check that the source is not a regular file.
  cp -i = copy and ask before overwriting an existing destination.
  -- = mark the end of options, so a filename beginning with "-" is treated
  as a filename rather than an option.

Full command to run:
  ./backup-file.sh notes.txt notes-backup.txt


SCRIPT TEMPLATE WITH A LOG FILE
-------------------------------
  #!/bin/bash
  LOGFILE="study.log"
  echo "$(date '+%Y-%m-%d %H:%M:%S') - Script started" >> "$LOGFILE"
  echo "Work is complete."
  echo "$(date '+%Y-%m-%d %H:%M:%S') - Script finished" >> "$LOGFILE"

Parts:
  LOGFILE = variable holding the log filename.
  $(date ...) = insert the current date and time.
  >> = append a line without replacing earlier log entries.
  "$LOGFILE" = use the filename stored in the variable.

Full command to run:
  ./my-script.sh


COMMON SCRIPT SYMBOLS AT A GLANCE
---------------------------------
$0       The script's name.
$1,$2    The first and second arguments.
$#       The number of arguments.
$@       All arguments; prefer "$@" when passing them on.
$?       Exit status of the last command (0 usually means success).
$(...)   Run a command and substitute its output.
$((...)) Calculate an integer expression.
&&       Run the next command only if the previous one succeeded.
||       Run the next command only if the previous one failed.
>        Replace a file with command output.
>>       Append command output to a file.

Reminder: script examples are templates. Change filenames and values to
match your task, and test with sample files before using them on important
data.