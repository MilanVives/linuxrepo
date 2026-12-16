INTRO TO LINUX - GROUPED COMMANDS AND SCRIPTS

=== adduser ===
sudo adduser newuser
Creates a user account.

=== advanced_script.sh ===
./advanced_script.sh -d
Runs the advanced_script.sh shell-script example.

=== alias ===
alias ll='ls -la'
Defines a shortcut for a command.
alias la='ls -la'
Defines a shortcut for a command.
alias grep='grep --color=auto'
Defines a shortcut for a command.
alias name='command'
Defines a shortcut for a command.
alias l='ls -CF'
Defines a shortcut for a command.
alias h='history'
Defines a shortcut for a command.
alias c='clear'
Defines a shortcut for a command.
alias ls='ls --color=auto'
Defines a shortcut for a command.
alias df='df -h'
Defines a shortcut for a command.
alias du='du -h'
Defines a shortcut for a command.
alias psg='ps aux | grep'
Defines a shortcut for a command.
alias ports='netstat -tuln'
Defines a shortcut for a command.
alias myip='curl ifconfig.me'
Defines a shortcut for a command.
alias
Defines a shortcut for a command.
alias ll
Defines a shortcut for a command.
alias update='sudo apt update && sudo apt upgrade'
Defines a shortcut for a command.
alias install='sudo apt install'
Defines a shortcut for a command.
alias update='sudo apt update'
Defines a shortcut for a command.
alias upgrade='sudo apt upgrade'
Defines a shortcut for a command.
alias search='apt search'
Defines a shortcut for a command.
alias ..='cd ..'
Defines a shortcut for a command.
alias ...='cd ../..'
Defines a shortcut for a command.
alias home='cd ~'
Defines a shortcut for a command.
alias docs='cd ~/Documents'
Defines a shortcut for a command.
alias cp='cp -i'
Defines a shortcut for a command.
alias mv='mv -i'
Defines a shortcut for a command.
alias rm='rm -i'
Defines a shortcut for a command.
alias mkdir='mkdir -pv'
Defines a shortcut for a command.
alias top='htop'
Defines a shortcut for a command.
alias ps='ps aux'
Defines a shortcut for a command.
alias mount='mount | column -t'
Defines a shortcut for a command.
alias free='free -h'
Defines a shortcut for a command.
alias gs='git status'
Defines a shortcut for a command.
alias ga='git add'
Defines a shortcut for a command.
alias gc='git commit'
Defines a shortcut for a command.
alias gp='git push'
Defines a shortcut for a command.
alias gl='git log'
Defines a shortcut for a command.
alias | grep -E '^(ll|h)='
Defines a shortcut for a command.
alias broken='echo "Hello $USER"'
Defines a shortcut for a command.
alias problem='echo 'Hello $USER''
Defines a shortcut for a command.
alias fixed='echo '\''Hello $USER'\'''
Defines a shortcut for a command.
alias date_long="echo Today is $(date)"
Defines a shortcut for a command.
alias date_live='echo Today is $(date)'
Defines a shortcut for a command.
alias ll='ls -lh'
Defines a shortcut for a command.
alias lsize='ls -lhS'
Defines a shortcut for a command.

=== analyze_files.sh ===
./analyze_files.sh
Runs the analyze_files.sh shell-script example.

=== apropos ===
apropos file
Searches manual-page summaries by keyword.
apropos "list directory"
Searches manual-page summaries by keyword.
apropos keyword
Searches manual-page summaries by keyword.

=== apt ===
sudo apt update
Installs, updates, or removes Debian-based packages.
alias update='sudo apt update && sudo apt upgrade'
Installs, updates, or removes Debian-based packages.
sudo apt update && sudo apt install nginx && sudo systemctl start nginx
Installs, updates, or removes Debian-based packages.
sudo apt install libpam-pwquality
Installs, updates, or removes Debian-based packages.
sudo apt install plocate
Installs, updates, or removes Debian-based packages.
sudo apt install ncal
Installs, updates, or removes Debian-based packages.
sudo apt upgrade
Installs, updates, or removes Debian-based packages.
sudo apt install package
Installs, updates, or removes Debian-based packages.
sudo apt remove package
Installs, updates, or removes Debian-based packages.
sudo apt autoremove
Installs, updates, or removes Debian-based packages.
sudo apt search keyword
Installs, updates, or removes Debian-based packages.
sudo apt update && sudo apt upgrade -y
Installs, updates, or removes Debian-based packages.
apt update
Installs, updates, or removes Debian-based packages.
apt install -y nginx
Installs, updates, or removes Debian-based packages.
apt update && apt upgrade -y
Installs, updates, or removes Debian-based packages.
apt install -y fail2ban ufw
Installs, updates, or removes Debian-based packages.

=== ask.sh ===
./ask.sh
Runs the ask.sh shell-script example.

=== at ===
df -h | grep -E '[0-9]+%' | awk '{gsub(/%/, "", $5); if($5 > 90) print $1 " is critically full at " $5 "%"}'
Schedules a command to run once at a specified time.

=== awk ===
grep -v "^Name" employees.csv | awk -F, '{print $2}' | sort | uniq -c | sort -nr
Selects and transforms text using patterns and fields.
grep -v "^Name" employees.csv | cut -d, -f3 | \
awk '{sum+=$1; count++} END {printf "%.2f\n", sum/count}'
Selects and transforms text using patterns and fields.
grep -v "^Name" employees.csv | awk -F, '$4 >= 5 {print $1, $4}'
Selects and transforms text using patterns and fields.
awk '{for(i=1;i<=NF;i++) if($i ~ /@/) print $i}' mixed_data.txt | tr -d '()'
Selects and transforms text using patterns and fields.
awk '{match($0, /ID: ([0-9]+)/, arr); if(arr[1]) print arr[1]}' mixed_data.txt | sort -n
Selects and transforms text using patterns and fields.
ps aux | \
grep -v "^USER" | \
awk '{print $4, $11}' | \
sort -nr | \
head -10
Selects and transforms text using patterns and fields.
ps aux | awk 'NR>1 {mem+=$4; count++} END {printf "Average memory usage: %.2f%%\n", mem/count}'
Selects and transforms text using patterns and fields.
ps aux | awk 'NR>1 {users[$1]++} END {for(user in users) printf "%s: %d processes\n", user, users[user]}'
Selects and transforms text using patterns and fields.
who | awk '{print $1}' | sort | uniq | wc -l
Selects and transforms text using patterns and fields.
df -h | awk 'NR>1 && $5+0 > 80 {print "WARNING: " $1 " is " $5 " full"}'
Selects and transforms text using patterns and fields.
df -h | grep -E '[0-9]+%' | awk '{gsub(/%/, "", $5); if($5 > 90) print $1 " is critically full at " $5 "%"}'
Selects and transforms text using patterns and fields.
awk '{print $1}' access.log | sort | uniq -c | sort -nr
Selects and transforms text using patterns and fields.
awk '$9 >= 400 {print $0}' access.log
Selects and transforms text using patterns and fields.
awk '{print $6}' access.log | tr -d '"' | sort | uniq -c
Selects and transforms text using patterns and fields.
echo "a,b,c" | awk '{print $2}'
Selects and transforms text using patterns and fields.
echo "a,b,c" | awk -F, '{print $2}'
Selects and transforms text using patterns and fields.
awk -F: '$3 >= 1000 && $3 < 2000 {print $1}' /etc/group
Selects and transforms text using patterns and fields.
awk -F: '$3 == 0 {print $1}' /etc/passwd
Selects and transforms text using patterns and fields.
awk -F: '$3 == 0 {print $1 ": " $0}' /etc/passwd
Selects and transforms text using patterns and fields.
sudo awk -F: '$2 == "" {print $1}' /etc/shadow
Selects and transforms text using patterns and fields.
sudo awk -F: '$2 == "*" || $2 == "!" {print $1}' /etc/shadow
Selects and transforms text using patterns and fields.
awk -F: '{shells[$7]++} END {for(shell in shells) printf "%s: %d users\n", shell, shells[shell]}' /etc/passwd
Selects and transforms text using patterns and fields.
awk -F: '$3 < 1000 {print $1}' /etc/passwd | wc -l
Selects and transforms text using patterns and fields.
awk -F: '$3 >= 1000 {print $1}' /etc/passwd | wc -l
Selects and transforms text using patterns and fields.
awk -F: '{if(system("test -d " $6) != 0) print $1 ": " $6}' /etc/passwd
Selects and transforms text using patterns and fields.
for user in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
Selects and transforms text using patterns and fields.
mount | grep $(df . | tail -1 | awk '{print $1}')
Selects and transforms text using patterns and fields.
awk -F: '$3 >= 1000 {print $1}' /etc/passwd
Selects and transforms text using patterns and fields.
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'
Selects and transforms text using patterns and fields.
free -h | grep '^Mem:' | awk '{printf "Used: %s/%s (%.1f%%)\n", $3, $2, ($3/$2)*100}'
Selects and transforms text using patterns and fields.
df -h / | tail -1 | awk '{printf "Used: %s/%s (%s)\n", $3, $2, $5}'
Selects and transforms text using patterns and fields.
ip addr show | grep "inet " | awk '{print $2}' | head -3
Selects and transforms text using patterns and fields.
free | awk 'NR==2{printf "%.2f%%\n", $3*100/$2 }' | grep -E '(9[0-9]|100)' && log "WARNING: High memory usage"
Selects and transforms text using patterns and fields.
awk '{print $1}' file.txt
Selects and transforms text using patterns and fields.
awk -F',' '{print $3}' data.csv
Selects and transforms text using patterns and fields.
awk -F',' '{print NR, $2}' data.csv
Selects and transforms text using patterns and fields.
awk -F',' '{print "Col 3: (" NR ") " $3 "!"}' data.csv
Selects and transforms text using patterns and fields.
awk -F',' '{print "Column 3: (" NR ") " $3 "!"}' data.csv
Selects and transforms text using patterns and fields.
awk -F':' '{print $1 " -> " $7}' /etc/passwd
Selects and transforms text using patterns and fields.

=== backup-folder.sh ===
./backup-folder.sh Documents
Runs the backup-folder.sh shell-script example.

=== bash ===
bash -c 'echo "Temp: $MY_TEMP, Exported: $MY_EXPORTED"'
Starts a Bash process and runs the quoted command string with the current environment.
bash hello-world.sh
Runs the hello-world.sh script using Bash.
bash -x ./backup-folder.sh Documents
Runs the backup script with tracing enabled so each executed command is printed.
sudo bash -c 'echo "charlie ALL=(ALL) NOPASSWD: /usr/bin/systemctl status *" >> /etc/sudoers.d/charlie'
Adds a sudoers rule granting charlie passwordless access to the specified systemctl status command.
sudo bash -c 'echo "%developers ALL=(ALL) /usr/bin/apt update, /usr/bin/apt upgrade" >> /etc/sudoers.d/developers'
Adds a sudoers rule allowing developers to run the listed apt update and upgrade commands.
sudo bash -c 'echo "alice ALL=(ALL) NOPASSWD: /bin/systemctl restart nginx" >> /etc/sudoers.d/alice-nginx'
Adds a sudoers rule granting alice passwordless access to restart nginx; this grants elevated privileges.
sudo -u "$username" bash << EOF
Runs a Bash heredoc as the named user; the complete body and closing EOF are in the server-management chapter file.

=== bg ===
bg %1
Resumes a stopped job in the background.

=== bunzip2 ===
bunzip2 file.txt.bz2
Decompresses bzip2 files.

=== bzip2 ===
bzip2 file.txt
Compresses files using bzip2.
bzip2 -k file.txt
Compresses files using bzip2.

=== cal ===
cal
Displays a calendar.
cal 1 2024
Displays a calendar.
cal 2024
Displays a calendar.
cal -3
Displays a calendar.

=== cat ===
cat filename.txt
Displays or combines file contents.
cat hello.sh
Displays or combines file contents.
cat
Displays or combines file contents.
cat < input.txt
Displays or combines file contents.
cat greeting.txt
Displays or combines file contents.
cat found.txt
Displays or combines file contents.
cat errors.txt
Displays or combines file contents.
cat file.txt | \
grep "pattern" | \
sort | \
uniq -c | \
sort -nr
Displays or combines file contents.
cat original.txt
Displays or combines file contents.
cat softlink.txt
Displays or combines file contents.
cat hardlink.txt
Displays or combines file contents.
cat /etc/passwd | grep bash | cut -d: -f1 | sort
Displays or combines file contents.
cat file.txt
Displays or combines file contents.
cat file1.txt file2.txt file3.txt
Displays or combines file contents.
cat file1.txt file2.txt > combined.txt
Displays or combines file contents.
cat -n file.txt
Displays or combines file contents.
cat -A file.txt
Displays or combines file contents.
cat -s file.txt
Displays or combines file contents.
cat > newfile.txt
Displays or combines file contents.
cat /etc/passwd | tee users_backup.txt | head -5
Displays or combines file contents.
cat document.txt |
cat > sample.log << EOF
Displays or combines file contents.
cat > employees.csv << EOF
Displays or combines file contents.
cat > mixed_data.txt << EOF
Displays or combines file contents.
cat /etc/passwd | wc -l
Displays or combines file contents.
cat sample.log
Displays or combines file contents.
cat employees.csv
Displays or combines file contents.
cat mixed_data.txt
Displays or combines file contents.
cat > access.log << EOF
Displays or combines file contents.
cat > config.ini << EOF
Displays or combines file contents.
cat > greeting.sh << 'EOF'
Displays or combines file contents.
cat > interactive.sh << 'EOF'
Displays or combines file contents.
cat > count_files.sh << 'EOF'
Displays or combines file contents.
cat > file_checker.sh << 'EOF'
Displays or combines file contents.
cat > system_monitor.sh << 'EOF'
Displays or combines file contents.
cat > system_info.sh << 'EOF'
Displays or combines file contents.
cat > analyze_files.sh << 'EOF'
Displays or combines file contents.
cat > loop_examples.sh << 'EOF'
Displays or combines file contents.
cat > advanced_script.sh << 'EOF'
Displays or combines file contents.
cat /etc/passwd
Displays or combines file contents.
sudo cat /etc/shadow
Displays or combines file contents.
cat /etc/group
Displays or combines file contents.
cat /etc/shells
Displays or combines file contents.
sudo cat /etc/shadow | grep alice
Displays or combines file contents.
sudo cat /etc/sudoers.d/charlie
Displays or combines file contents.
cat > create_users.sh << 'EOF'
Displays or combines file contents.
cat > cleanup_users.sh << 'EOF'
Displays or combines file contents.
cat > password_policy.sh << 'EOF'
Displays or combines file contents.
cat private/secret.txt
Displays or combines file contents.
cat public/readme.txt
Displays or combines file contents.
sudo -u testuser cat private/secret.txt 2>&1 || echo "Expected: Permission denied for private file"
Displays or combines file contents.
sudo -u testuser cat public/readme.txt 2>&1 && echo "Success: Public file accessible"
Displays or combines file contents.
find . -name "*.log" -exec echo "=== {} ===" \; -exec cat {} \;
Displays or combines file contents.
cat > security_report.txt << EOF
Displays or combines file contents.
cat security_report.txt
Displays or combines file contents.
cat /proc/meminfo
Displays or combines file contents.
cat /etc/os-release
Displays or combines file contents.
cat > /var/www/html/index.html << 'EOF'
Displays or combines file contents.
cat > /usr/local/bin/system-monitor.sh << 'EOF'
Displays or combines file contents.
cat > /usr/local/bin/daily-backup.sh << 'EOF'
Displays or combines file contents.
cat /etc/os-release | head -5
Displays or combines file contents.
cat "$REPORT_FILE"
Displays or combines file contents.
cat /tmp/world_writable_files.txt >> "$LOG_FILE"
Displays or combines file contents.
cat > system_dashboard.sh << 'EOF'
Displays or combines file contents.
cat > system_maintenance.sh << 'EOF'
Displays or combines file contents.
cat > system_maintenance_test.sh << 'EOF'
Displays or combines file contents.
cat > user_environment_setup.sh << 'EOF'
Displays or combines file contents.
cat > test_environment_setup.sh << 'EOF'
Displays or combines file contents.
cat > integration_test.sh << 'EOF'
Displays or combines file contents.
cat > cleanup_labs.sh << 'EOF'
Displays or combines file contents.
cat /etc/passwd | sort
Displays or combines file contents.
cat filenames.txt | xargs touch
Displays or combines file contents.
cat filenames.txt | xargs -n 1 touch ~/
Displays or combines file contents.
cat filenames.txt | xargs -I{} touch ~/{}
Displays or combines file contents.
cat newfiles.txt | xargs -I{} touch ~/{}
Displays or combines file contents.
cat dirs_to_remove.txt | xargs rmdir
Displays or combines file contents.

=== cd ===
cd ~
Changes the current directory.
cd $HOME
Changes the current directory.
cd /home/username
Changes the current directory.
cd
Changes the current directory.
cd /
Changes the current directory.
cd /path/to/directory
Changes the current directory.
cd ..
Changes the current directory.
cd -
Changes the current directory.
cd /usr/bin
Changes the current directory.
cd linux_practice
Changes the current directory.
cd ~/linux_practice
Changes the current directory.
cd ../sibling_directory
Changes the current directory.
cd ../../..
Changes the current directory.
cd ../../../other_branch/subdirectory
Changes the current directory.
cd $(printf '../%.0s' {1..N})
Changes the current directory.
cd /ho<TAB>
Changes the current directory.
cd ~/mybin
Changes the current directory.
cd /tmp
Changes the current directory.
cd "My Documents"
Changes the current directory.
cd /tmp; ls; pwd
Changes the current directory.
mkdir test; cd test; touch file.txt
Changes the current directory.
cd /tmp && ls
Changes the current directory.
cd /nonexistent || echo "Directory not found"
Changes the current directory.
cd /tmp && mkdir test && cd test && touch file.txt || echo "Something failed"
Changes the current directory.
cd /var/log &&
Changes the current directory.
cd /tmp && pwd || echo "Could not change directory"
Changes the current directory.
cd /tmp && \
mkdir lab5 && \
cd lab5 && \
touch file1.txt file2.txt && \
ls -la || \
echo "Something went wrong"
Changes the current directory.
cd test/deep/directory
Changes the current directory.
cd /tmp && \
mkdir lab5_existing && \
cd nonexistent_dir && \
touch file.txt || \
echo "Chain failed as expected"
Changes the current directory.
cd ~ && rm -rf /tmp/lab5 /tmp/lab5_existing
Changes the current directory.
cd /tmp && pwd && cd ~ && pwd
Changes the current directory.
mkdir globbing_test && cd globbing_test
Changes the current directory.
mkdir archive_test && cd archive_test
Changes the current directory.
mkdir links_test && cd links_test
Changes the current directory.
mkdir dd_test && cd dd_test
Changes the current directory.
cd ../test_link
Changes the current directory.
cd - && cd links_test
Changes the current directory.
mkdir temp_test && cd temp_test
Changes the current directory.
cd .. && rm -rf temp_test
Changes the current directory.
mkdir temp_archive && cd temp_archive
Changes the current directory.
cd .. && rm -rf temp_archive
Changes the current directory.
mkdir temp_links && cd temp_links
Changes the current directory.
cd .. && rm -rf temp_links
Changes the current directory.
mkdir script_test && cd script_test
Changes the current directory.
cd ~/permission_lab
Changes the current directory.
cd /opt/shared_project
Changes the current directory.
cd ~/temp_shared
Changes the current directory.
cd special_examples
Changes the current directory.
cd ~/find_lab
Changes the current directory.

=== chage ===
sudo chage -l username
Views or changes password-aging rules.
sudo chage -M 90 -m 7 -W 7 username
Views or changes password-aging rules.
sudo chage -d 0 username
Views or changes password-aging rules.
sudo chage -E 2027-06-30 username
Views or changes password-aging rules.
sudo chage -l alice
Views or changes password-aging rules.

=== chgrp ===
chgrp developers file.txt
Changes a file or directory group owner.
sudo chgrp -R developers project/
Changes a file or directory group owner.
sudo chgrp developers /opt/project
Changes a file or directory group owner.
sudo chgrp developers /opt/shared_project
Changes a file or directory group owner.
chgrp developers "$PROJECT_DIR"
Changes a file or directory group owner.
chgrp -R developers "$PROJECT_DIR"
Changes a file or directory group owner.

=== chmod ===
chmod +x hello.sh
Changes file or directory permissions.
chmod +x hello-world.sh
Changes file or directory permissions.
chmod +x greeting.sh
Changes file or directory permissions.
chmod +x interactive.sh
Changes file or directory permissions.
chmod +x count_files.sh
Changes file or directory permissions.
chmod +x file_checker.sh
Changes file or directory permissions.
chmod +x system_monitor.sh
Changes file or directory permissions.
chmod +x system_info.sh
Changes file or directory permissions.
chmod +x analyze_files.sh
Changes file or directory permissions.
chmod +x loop_examples.sh
Changes file or directory permissions.
chmod +x advanced_script.sh
Changes file or directory permissions.
chmod +x test_script.sh
Changes file or directory permissions.
sudo chmod 750 /home/username
Changes file or directory permissions.
chmod +x create_users.sh
Changes file or directory permissions.
chmod +x cleanup_users.sh
Changes file or directory permissions.
chmod +x password_policy.sh
Changes file or directory permissions.
chmod u+x script.sh
Changes file or directory permissions.
chmod g+w file.txt
Changes file or directory permissions.
chmod a+r file.txt
Changes file or directory permissions.
chmod +x script.sh
Changes file or directory permissions.
chmod o-r file.txt
Changes file or directory permissions.
chmod g-w file.txt
Changes file or directory permissions.
chmod u=rw file.txt
Changes file or directory permissions.
chmod o= file.txt
Changes file or directory permissions.
chmod u=rwx,g=rx,o= script.sh
Changes file or directory permissions.
chmod 644 file.txt
Changes file or directory permissions.
chmod 755 script.sh
Changes file or directory permissions.
chmod 600 private.txt
Changes file or directory permissions.
chmod 700 private_dir/
Changes file or directory permissions.
chmod -R g+w project/
Changes file or directory permissions.
chmod 700 ~/.ssh/
Changes file or directory permissions.
chmod 600 ~/.ssh/id_ed25519
Changes file or directory permissions.
chmod 644 ~/.ssh/id_ed25519.pub
Changes file or directory permissions.
chmod 444 backup.tar.gz
Changes file or directory permissions.
chmod 664 shared.txt
Changes file or directory permissions.
sudo chmod -R g+w /opt/project/
Changes file or directory permissions.
chmod 2775 project/
Changes file or directory permissions.
sudo chmod 2775 /opt/project
Changes file or directory permissions.
chmod 1777 shared_dir/
Changes file or directory permissions.
chmod 700 private/
Changes file or directory permissions.
chmod 600 private/secret.txt
Changes file or directory permissions.
chmod 770 shared/
Changes file or directory permissions.
chmod 660 shared/team.txt
Changes file or directory permissions.
chmod 755 public/
Changes file or directory permissions.
chmod 644 public/readme.txt
Changes file or directory permissions.
sudo chmod 2775 /opt/shared_project
Changes file or directory permissions.
chmod 1777 ~/temp_shared
Changes file or directory permissions.
chmod +x ~/find_lab/scripts/*.sh
Changes file or directory permissions.
chmod u+x shared/team.txt
Changes file or directory permissions.
chmod g-w shared/team.txt
Changes file or directory permissions.
chmod o+r private/secret.txt
Changes file or directory permissions.
chmod o-r private/secret.txt
Changes file or directory permissions.
chmod 4755 test_suid.sh
Changes file or directory permissions.
chmod 755 test_suid.sh
Changes file or directory permissions.
chmod 2755 sgid_script.sh
Changes file or directory permissions.
chmod 6644 combined_file
Changes file or directory permissions.
chmod 7644 combined_file
Changes file or directory permissions.
chmod +x ~/find_lab/scripts/*.py
Changes file or directory permissions.
sudo chmod +x /etc/cron.daily/backup
Changes file or directory permissions.
chmod 2775 "$PROJECT_DIR"
Changes file or directory permissions.
chmod -R 2775 "$PROJECT_DIR"
Changes file or directory permissions.
chmod -R 644 /var/www/html
Changes file or directory permissions.
chmod +x /usr/local/bin/system-monitor.sh
Changes file or directory permissions.
chmod +x /usr/local/bin/daily-backup.sh
Changes file or directory permissions.
chmod 644 /etc/passwd
Changes file or directory permissions.
chmod 600 /etc/shadow
Changes file or directory permissions.
chmod 644 /etc/group
Changes file or directory permissions.
chmod +x system_dashboard.sh
Changes file or directory permissions.
chmod +x system_maintenance.sh
Changes file or directory permissions.
chmod +x system_maintenance_test.sh
Changes file or directory permissions.
chmod +x user_environment_setup.sh
Changes file or directory permissions.
chmod +x test_environment_setup.sh
Changes file or directory permissions.
chmod +x integration_test.sh
Changes file or directory permissions.
chmod +x cleanup_labs.sh
Changes file or directory permissions.
chmod who[+-=]permission[,who[+-=]permission] file
Changes file or directory permissions.
chmod u=rw,g=r,o= file.txt
Changes file or directory permissions.
chmod u=,g=r,o=rx script.sh
Changes file or directory permissions.
chmod a+x script.sh
Changes file or directory permissions.
chmod 600 private.key
Changes file or directory permissions.
chmod 502 file.txt
Changes file or directory permissions.
chmod 644 ~/mydir/*
Changes file or directory permissions.
chmod 634 ~/executables/*
Changes file or directory permissions.
chmod u=,g=r,o=rx examenscript.sh
Changes file or directory permissions.
chmod u+x *.sh
Changes file or directory permissions.
chmod u-w,o=r file.txt
Changes file or directory permissions.
chmod 502 report.txt
Changes file or directory permissions.

=== chown ===
sudo chown alice file.txt
Changes file or directory ownership.
sudo chown alice:developers file.txt
Changes file or directory ownership.
sudo chown :developers file.txt
Changes file or directory ownership.
sudo chown alice: file.txt
Changes file or directory ownership.
sudo chown -R alice:alice /home/alice
Changes file or directory ownership.
sudo chown -R www-data:www-data /var/www/html/
Changes file or directory ownership.
sudo chown -R alice:alice /home/alice/
Changes file or directory ownership.
sudo chown -R :developers /opt/project/
Changes file or directory ownership.
chown -R www-data:www-data /var/www/html
Changes file or directory ownership.

=== chpasswd ===
echo "alice:alice123" | sudo chpasswd
Changes account passwords from standard input.
echo "bob:bob123" | sudo chpasswd
Changes account passwords from standard input.
echo "charlie:charlie123" | sudo chpasswd
Changes account passwords from standard input.
echo "$user:password123" | chpasswd
Changes account passwords from standard input.
echo "webadmin:webpass123" | chpasswd
Changes account passwords from standard input.

=== clear ===
clear
Clears the terminal display.

=== column ===
alias mount='mount | column -t'
Formats text into aligned columns.

=== comm ===
comm a.txt b.txt
Compares two sorted files line by line.
comm sorted1.txt sorted2.txt
Compares two sorted files line by line.
comm -12 sorted1.txt sorted2.txt
Compares two sorted files line by line.
comm -23 sorted1.txt sorted2.txt
Compares two sorted files line by line.
comm -13 sorted1.txt sorted2.txt
Compares two sorted files line by line.
comm -12 ~/users.txt ~/groups.txt
Compares two sorted files line by line.
comm -23 ~/users.txt ~/groups.txt
Compares two sorted files line by line.
comm -23 ~/users.txt ~/groups.txt | wc -l
Compares two sorted files line by line.
comm file1.txt file2.txt
Compares two sorted files line by line.
comm -12 file1.txt file2.txt
Compares two sorted files line by line.
comm -23 file1.txt file2.txt
Compares two sorted files line by line.
comm -13 file1.txt file2.txt
Compares two sorted files line by line.
comm -12 list_a.txt list_b.txt
Compares two sorted files line by line.
comm -23 list_a.txt list_b.txt
Compares two sorted files line by line.

=== command ===
command --help
Runs a command while bypassing shell aliases and functions.
command -v ls
Runs a command while bypassing shell aliases and functions.
command > file.txt
Runs a command while bypassing shell aliases and functions.
command >> file.txt
Runs a command while bypassing shell aliases and functions.
command 2> error.txt
Runs a command while bypassing shell aliases and functions.
command 2>> error.txt
Runs a command while bypassing shell aliases and functions.
command > output.txt 2>&1
Runs a command while bypassing shell aliases and functions.
command &> output.txt
Runs a command while bypassing shell aliases and functions.
command > output.txt 2> error.txt
Runs a command while bypassing shell aliases and functions.
command > /dev/null
Runs a command while bypassing shell aliases and functions.
command 2> /dev/null
Runs a command while bypassing shell aliases and functions.
command > /dev/null 2>&1
Runs a command while bypassing shell aliases and functions.
command &> /dev/null
Runs a command while bypassing shell aliases and functions.
command < file.txt
Runs a command while bypassing shell aliases and functions.
command << DELIMITER
Runs a command while bypassing shell aliases and functions.
command <<< "input string"
Runs a command while bypassing shell aliases and functions.
command -v command_name
Runs a command while bypassing shell aliases and functions.
if command -v git > /dev/null; then
Runs a command while bypassing shell aliases and functions.
command -v docker && echo "Docker available"
Runs a command while bypassing shell aliases and functions.
command -v git && echo "Git available"
Runs a command while bypassing shell aliases and functions.
command -v python3 && echo "Python 3 available"
Runs a command while bypassing shell aliases and functions.
command &
Runs a command while bypassing shell aliases and functions.
command -v python3
Runs a command while bypassing shell aliases and functions.
command -v docker
Runs a command while bypassing shell aliases and functions.
command -v git
Runs a command while bypassing shell aliases and functions.
if command -v git >/dev/null; then
Runs a command while bypassing shell aliases and functions.
sudo command
Runs a command while bypassing shell aliases and functions.
sudo -u alice command
Runs a command while bypassing shell aliases and functions.
if command -v getcap >/dev/null 2>&1; then
Runs a command while bypassing shell aliases and functions.
if command -v setfacl >/dev/null 2>&1; then
Runs a command while bypassing shell aliases and functions.
if command -v attr >/dev/null 2>&1; then
Runs a command while bypassing shell aliases and functions.
if command -v getenforce >/dev/null 2>&1 && [ "$(getenforce 2>/dev/null)" != "Disabled" ]; then
Runs a command while bypassing shell aliases and functions.
nohup command &
Runs a command while bypassing shell aliases and functions.
nice -n 10 command
Runs a command while bypassing shell aliases and functions.
nice -n -5 command
Runs a command while bypassing shell aliases and functions.
command | tee file.txt
Runs a command while bypassing shell aliases and functions.
command | tee file.txt | next
Runs a command while bypassing shell aliases and functions.
command | tee -a file.txt
Runs a command while bypassing shell aliases and functions.

=== count_files.sh ===
./count_files.sh
Runs the count_files.sh shell-script example.

=== count-files.sh ===
./count-files.sh
Runs the count-files.sh shell-script example.

=== cp ===
cp file1.txt file2.txt
Copies files or directories.
cp report.txt backup.txt
Copies files or directories.
cp -r directory1 directory2
Copies files or directories.
cp -r project project-backup
Copies files or directories.
cp --help
Copies files or directories.
cp *.txt backup/
Copies files or directories.
cp -v notes.txt notes_copy.txt
Copies files or directories.
cp -i notes.txt commands.txt
Copies files or directories.
cp -r backup/ test_dir/
Copies files or directories.
cp "old file.txt" "new file.txt"
Copies files or directories.
cp large_file.iso backup/ &
Copies files or directories.
mkdir backup && cp file.txt backup/
Copies files or directories.
cp important.txt backup/ && echo "Backup successful" || echo "Backup failed"
Copies files or directories.
cp newfile.txt backup.txt && echo "Backup created" || echo "Backup failed"
Copies files or directories.
cp important.txt backup/ || { echo "Backup failed!"; exit 1; }
Copies files or directories.
cp *.{txt,doc,pdf} ~/backup/
Copies files or directories.
cp *.jpg ~/Pictures/
Copies files or directories.
cp original.txt backup.txt
Copies files or directories.
cp backup.txt original.txt
Copies files or directories.
cp "$source_file" "$destination"
Copies files or directories.
cp -r ~/permission_lab /tmp/
Copies files or directories.
cp /etc/resolvconf/update.d/libc /tmp/
Copies files or directories.
cp libc /tmp/
Copies files or directories.
cp documents/report.pdf backup/
Copies files or directories.

=== crontab ===
crontab -e
Views or edits scheduled recurring jobs.
crontab -l
Views or edits scheduled recurring jobs.
crontab -r
Views or edits scheduled recurring jobs.
sudo crontab -e -u username
Views or edits scheduled recurring jobs.
echo "*/5 * * * * /usr/local/bin/system-monitor.sh" | crontab -
Views or edits scheduled recurring jobs.

=== cut ===
cat /etc/passwd | grep bash | cut -d: -f1 | sort
Extracts selected fields or character positions.
cut -d: -f1,6 /etc/passwd
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd
Extracts selected fields or character positions.
cut -d: -f1,3 /etc/passwd
Extracts selected fields or character positions.
cut -d: -f1-3 /etc/passwd
Extracts selected fields or character positions.
cut -d: -f6- /etc/passwd
Extracts selected fields or character positions.
cut -d, -f2 data.csv
Extracts selected fields or character positions.
cut -d' ' -f1 file.txt
Extracts selected fields or character positions.
cut -f1 file.txt
Extracts selected fields or character positions.
echo "2024-01-15" | cut -c1-4
Extracts selected fields or character positions.
cut -c1-5 file.txt
Extracts selected fields or character positions.
cut -c1,3,5 file.txt
Extracts selected fields or character positions.
cut -c10- file.txt
Extracts selected fields or character positions.
cut -c-10 file.txt
Extracts selected fields or character positions.
echo "Hello World" | cut -c1-5
Extracts selected fields or character positions.
ls -l /etc/passwd | tr -s ' ' | cut -d' ' -f5,9
Extracts selected fields or character positions.
echo "https://www.example.com/path" | cut -d/ -f3
Extracts selected fields or character positions.
cut -d, -f1,3 data.csv
Extracts selected fields or character positions.
cut -d, -f2- data.csv
Extracts selected fields or character positions.
echo "2024-01-15" | cut -d- -f1
Extracts selected fields or character positions.
df -h | tr -s ' ' | cut -d' ' -f1,5
Extracts selected fields or character positions.
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -nr
Extracts selected fields or character positions.
cut -d: -f7 /etc/passwd | sort | uniq | wc -l
Extracts selected fields or character positions.
cut -d: -f4 /etc/passwd | sort | uniq -d
Extracts selected fields or character positions.
grep "ERROR" log.txt | cut -d' ' -f4 | sort | uniq -c
Extracts selected fields or character positions.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c | sort -nr | head -3
Extracts selected fields or character positions.
grep "404" access.log | cut -d' ' -f1
Extracts selected fields or character positions.
grep "404" access.log | cut -d' ' -f1 | sort
Extracts selected fields or character positions.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c
Extracts selected fields or character positions.
cut -d, -f2 |
grep "/bin/bash$" /etc/passwd | cut -d: -f1 | sort
Extracts selected fields or character positions.
ps aux | sort -k4 -nr | head -5 | tr -s ' ' | cut -d' ' -f4,11
Extracts selected fields or character positions.
cut -d, -f1,2 employees.csv
Extracts selected fields or character positions.
cut -d, -f3 employees.csv | grep -v "Salary"
Extracts selected fields or character positions.
cut -d, -f3 |
cut -d' ' -f2 |
Extracts selected fields or character positions.
cut -d' ' -f4,11 |
who | cut -d' ' -f1 | sort | uniq -c
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | head -5
Extracts selected fields or character positions.
cut -d: -f1,6 /etc/passwd | head -3
Extracts selected fields or character positions.
grep '^VERSION' /etc/os-release | cut -d= -f2
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | cut -c1-3 | head -5
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | head -5 | tr 'a-z' 'A-Z'
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | head -5 | tr '[:lower:]' '[:upper:]'
Extracts selected fields or character positions.
ls -l /etc/passwd /etc/group /etc/hostname | tr -s ' ' | cut -d' ' -f5,9
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | sort -r
Extracts selected fields or character positions.
sort -t: -k3 -n /etc/passwd | cut -d: -f1,3 | head -5
Extracts selected fields or character positions.
cut -d: -f7 /etc/passwd | sort -u | wc -l
Extracts selected fields or character positions.
cut -d: -f1 /etc/passwd | sort > ~/users.txt
Extracts selected fields or character positions.
head -1 employees.csv && tail -n +2 employees.csv | cut -d, -f1,3
Extracts selected fields or character positions.
grep -v "^Name" employees.csv | \
cut -d, -f2 | \
sort | \
uniq -c | \
sort -nr
Extracts selected fields or character positions.
grep -v "^Name" employees.csv | \
cut -d, -f3 | \
sort -n | \
tail -3
Extracts selected fields or character positions.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | head -1
Extracts selected fields or character positions.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | tail -1
Extracts selected fields or character positions.
grep -v "^Name" employees.csv | cut -d, -f3 | \
awk '{sum+=$1; count++} END {printf "%.2f\n", sum/count}'
Extracts selected fields or character positions.
grep ",IT," employees.csv | cut -d, -f1,3
Extracts selected fields or character positions.
grep -o 'ID: [0-9]\+' mixed_data.txt | \
cut -d' ' -f2 | \
sort -n
Extracts selected fields or character positions.
grep "^host=" config.ini | cut -d= -f2
Extracts selected fields or character positions.
echo "name;age,city|country" | tr ';,|' '\t' | cut -f1,3
Extracts selected fields or character positions.
echo "a:b:c" | cut -d: -f2
Extracts selected fields or character positions.
echo "a:b:c" | cut -d, -f2
Extracts selected fields or character positions.
echo "a,b,c" | cut -d, -f2
Extracts selected fields or character positions.
my_shell=$(grep "^$USER:" /etc/passwd | cut -d: -f7)
Extracts selected fields or character positions.
for user in $(cut -d: -f1 /etc/passwd); do
Extracts selected fields or character positions.
cut -d: -f1,3 /etc/passwd | grep ":0$"
Extracts selected fields or character positions.
sudo cut -d: -f1,2 /etc/shadow | grep ":$"
Extracts selected fields or character positions.
getent passwd alice | cut -d: -f7
Extracts selected fields or character positions.
getent passwd charlie | cut -d: -f7
Extracts selected fields or character positions.
cut -d: -f1 /etc/group | sort
Extracts selected fields or character positions.
getent group sudo | cut -d: -f4 | tr ',' '\n'
Extracts selected fields or character positions.
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
Extracts selected fields or character positions.
cut -d':' -f1 /etc/passwd
Extracts selected fields or character positions.
cut -d':' -f1,6 /etc/passwd
Extracts selected fields or character positions.
cut -d',' -f2- data.csv
Extracts selected fields or character positions.
grep "bash" /etc/passwd | cut -d':' -f1
Extracts selected fields or character positions.
grep "^root" /etc/passwd | cut -d':' -f6
Extracts selected fields or character positions.
grep "/bin/bash" /etc/passwd | cut -d':' -f6
Extracts selected fields or character positions.
grep -v ':$' /etc/group | cut -d':' -f1
Extracts selected fields or character positions.

=== date ===
date
Displays or formats the current date and time.
date > current_time.txt
Displays or formats the current date and time.
date >> log.txt
Displays or formats the current date and time.
pwd; ls; date
Displays or formats the current date and time.
pwd; date; whoami
Displays or formats the current date and time.
date | tee -a logfile.txt
Displays or formats the current date and time.
date +%F | tr -d '-'
Displays or formats the current date and time.
date +%F
Displays or formats the current date and time.
date "+%Y-%m-%d %H:%M:%S"
Displays or formats the current date and time.
date "+%A %d %B %Y"
Displays or formats the current date and time.
date -u
Displays or formats the current date and time.
date -d "yesterday"
Displays or formats the current date and time.
date -d "next monday"
Displays or formats the current date and time.
date -d "2024-01-15" +%A
Displays or formats the current date and time.
date +%s
Displays or formats the current date and time.
date -d @1705329000
Displays or formats the current date and time.
DATE=$(date +%Y%m%d_%H%M%S)
Displays or formats the current date and time.

=== dd ===
dd if=input_file of=output_file [options]
Copies and converts data in blocks.
dd if=/dev/zero of=test.img bs=1M count=1
Copies and converts data in blocks.
dd if=/dev/zero of=large.file bs=1M count=100
Copies and converts data in blocks.
dd if=/dev/urandom of=random.dat bs=1K count=10
Copies and converts data in blocks.
dd if=/dev/sda of=disk_backup.img bs=4M
Copies and converts data in blocks.
dd if=/dev/sda1 of=partition_backup.img bs=4M
Copies and converts data in blocks.
dd if=disk_backup.img of=/dev/sda bs=4M
Copies and converts data in blocks.
dd if=/dev/sda bs=4M | pv | dd of=backup.img bs=4M
Copies and converts data in blocks.
dd if=linux.iso of=/dev/sdX bs=4M status=progress
Copies and converts data in blocks.
dd if=/dev/zero of=test.img bs=1M count=1000 oflag=direct
Copies and converts data in blocks.
dd if=test.img of=/dev/null bs=1M iflag=direct
Copies and converts data in blocks.
dd if=/dev/sda of=sda_backup.img bs=4M status=progress
Copies and converts data in blocks.
dd if=/dev/sda of=/dev/sdb bs=4M status=progress
Copies and converts data in blocks.
dd if=/dev/nvme0n1 of=nvme_backup.img bs=4M status=progress
Copies and converts data in blocks.
dd if=/dev/nvme0n1p1 of=nvme_partition1.img bs=4M status=progress
Copies and converts data in blocks.
dd if=ubuntu.iso of=/dev/sdd bs=4M status=progress && sync
Copies and converts data in blocks.
dd if=/dev/mmcblk0 of=sdcard_backup.img bs=4M status=progress
Copies and converts data in blocks.
dd if=/dev/zero of=disk.img bs=1M count=100
Copies and converts data in blocks.
dd if=/dev/zero of=1MB.file bs=1M count=1
Copies and converts data in blocks.
dd if=/dev/zero of=10MB.file bs=1M count=10
Copies and converts data in blocks.
dd if=1MB.file of=copy.file bs=4K
Copies and converts data in blocks.
dd if=/dev/urandom of=random.dat bs=1K count=5
Copies and converts data in blocks.
dd if=/dev/zero of=1MB_4K.file bs=4K count=256
Copies and converts data in blocks.
time dd if=1MB.file of=copy_1K.file bs=1K
Copies and converts data in blocks.
time dd if=1MB.file of=copy_64K.file bs=64K
Copies and converts data in blocks.
dd if=/dev/zero of=sparse.file bs=1M seek=100 count=1
Copies and converts data in blocks.
dd if=/dev/zero of=test.img bs=1M count=50
Copies and converts data in blocks.
dd if=test.img of=backup.img bs=64K
Copies and converts data in blocks.
dd if=/dev/zero of=performance.test bs=1M count=100 oflag=dsync
Copies and converts data in blocks.
dd if=/dev/sda1 of=disk_image.img bs=4M status=progress
Copies and converts data in blocks.
dd if=disk_image.img of=/dev/sdb1 bs=4M
Copies and converts data in blocks.
dd if=/dev/zero of=test bs=1M count=100 status=progress
Copies and converts data in blocks.
dd if=/dev/zero of=test.dat bs=1K count=1 2>/dev/null
Copies and converts data in blocks.
sudo dd if=/dev/sda of=/backup/disk_image.img bs=4M status=progress
Copies and converts data in blocks.
sudo dd if=/dev/sda bs=4M | gzip > /backup/disk_image.img.gz
Copies and converts data in blocks.
sudo gunzip -c /backup/disk_image.img.gz | dd of=/dev/sda bs=4M
Copies and converts data in blocks.

=== delgroup ===
sudo delgroup groupname
Removes a group account.

=== df ===
df -i
Shows filesystem space usage.
df -h | tr -s ' ' | cut -d' ' -f1,5
Shows filesystem space usage.
df -h | grep -v "^Filesystem" |
df -h | grep -v "^Filesystem" | \
sort -k5 -nr | \
head -5
Shows filesystem space usage.
df -h | awk 'NR>1 && $5+0 > 80 {print "WARNING: " $1 " is " $5 " full"}'
Shows filesystem space usage.
df -h | grep -E '[0-9]+%' | awk '{gsub(/%/, "", $5); if($5 > 90) print $1 " is critically full at " $5 "%"}'
Shows filesystem space usage.
df -h
Shows filesystem space usage.
df -h | head -5
Shows filesystem space usage.
df -h / | tail -1 | awk '{printf "Used: %s/%s (%s)\n", $3, $2, $5}'
Shows filesystem space usage.
df -h | grep -E '(9[0-9]%|100%)' && log "WARNING: High disk usage detected"
Shows filesystem space usage.

=== diff ===
diff -r project/ restore_test/project/
Shows line-by-line differences between files.
diff 1MB.file copy.file
Shows line-by-line differences between files.

=== dig ===
dig google.com
Queries DNS records.

=== dnf ===
sudo dnf update
Installs, updates, or removes Fedora-family packages.
sudo dnf install package
Installs, updates, or removes Fedora-family packages.
sudo dnf remove package
Installs, updates, or removes Fedora-family packages.

=== dpkg ===
dpkg -l
Installs or inspects Debian packages.

=== du ===
du -h project.tar*
Shows disk usage for files and directories.
du -sh project/
Shows disk usage for files and directories.
du -b *.file
Shows disk usage for files and directories.
du -sh * | sort -h
Shows disk usage for files and directories.
du -sh * | sort -hr | head -5
Shows disk usage for files and directories.
du -sh /* 2>/dev/null | sort -hr | head -10
Shows disk usage for files and directories.
du -sh directory/
Shows disk usage for files and directories.
du -h --max-depth=1
Shows disk usage for files and directories.
du -sh /* | sort -hr
Shows disk usage for files and directories.

=== echo ===
echo "=== Exercise 1 Verification ==="
Prints text or variable values.
echo "=== Exercise 2 Verification ==="
Prints text or variable values.
echo "=== Exercise 3 Verification ==="
Prints text or variable values.
echo $VARIABLE_NAME
Prints text or variable values.
echo $HOME
Prints text or variable values.
echo $USER
Prints text or variable values.
echo $PATH
Prints text or variable values.
echo $PWD
Prints text or variable values.
echo $PS1
Prints text or variable values.
echo $SHELL
Prints text or variable values.
echo $MY_VARIABLE
Prints text or variable values.
echo "My name is $NAME"
Prints text or variable values.
echo "The answer is $NUMBER"
Prints text or variable values.
echo $PATH | tr ':' '\n'
Prints text or variable values.
echo "Home: $HOME"
Prints text or variable values.
echo "User: $USER"
Prints text or variable values.
echo "Shell: $SHELL"
Prints text or variable values.
echo "Path: $PATH"
Prints text or variable values.
echo "Student: $MY_NAME"
Prints text or variable values.
echo "Course: $MY_COURSE"
Prints text or variable values.
echo '#!/bin/bash' > hello.sh
Prints text or variable values.
echo 'echo "Hello from my script!"' >> hello.sh
Prints text or variable values.
echo "Last command status: $?"
Prints text or variable values.
echo "Shell process ID: $$"
Prints text or variable values.
echo ${#VAR}
Prints text or variable values.
echo ${VAR:0:5}
Prints text or variable values.
echo ${VAR:6}
Prints text or variable values.
echo ${VAR:-"default"}
Prints text or variable values.
echo ${VAR:="default"}
Prints text or variable values.
echo $VAR_NAME
Prints text or variable values.
echo $MY_NAME
Prints text or variable values.
echo "$MY_NAME"
Prints text or variable values.
echo '$MY_NAME'
Prints text or variable values.
echo $PATH | tr ':' '\n' | head -5
Prints text or variable values.
echo ${UNDEFINED_VAR:-"default value"}
Prints text or variable values.
echo ${USER:-"unknown"}
Prints text or variable values.
echo 'export PATH="$HOME/mybin:$PATH"' >> ~/.bashrc
Prints text or variable values.
echo $NONEXISTENT
Prints text or variable values.
echo "${NONEXISTENT:-default}"
Prints text or variable values.
echo "$CORRECT"
Prints text or variable values.
echo $PATH | grep mybin
Prints text or variable values.
echo "=== Environment Variables ==="
Prints text or variable values.
echo "HOME: $HOME"
Prints text or variable values.
echo "USER: $USER"
Prints text or variable values.
echo "SHELL: $SHELL"
Prints text or variable values.
echo "MY_COURSE: $MY_COURSE"
Prints text or variable values.
echo "=== PATH Configuration ==="
Prints text or variable values.
echo "=== Custom Script ==="
Prints text or variable values.
echo "=== History ==="
Prints text or variable values.
echo "Hello World"
Prints text or variable values.
echo "Hello World" > output.txt
Prints text or variable values.
echo "New line" >> file.txt
Prints text or variable values.
echo "Hello World" > greeting.txt
Prints text or variable values.
echo 'Hello $NAME'
Prints text or variable values.
echo 'The cost is $5'
Prints text or variable values.
echo 'Today is $(date)'
Prints text or variable values.
echo "Hello $NAME"
Prints text or variable values.
echo "The cost is \$5"
Prints text or variable values.
echo "Today is $(date)"
Prints text or variable values.
echo "User's home directory: $HOME"
Prints text or variable values.
echo 'Use "double quotes" for variables'
Prints text or variable values.
echo "$MESSAGE 'World' from Linux"
Prints text or variable values.
echo -e "Line 1\nLine 2"
Prints text or variable values.
echo -e "Tab\there"
Prints text or variable values.
echo -e "Bell\a"
Prints text or variable values.
echo -e "Backspace\b"
Prints text or variable values.
echo "Literal\ntext"
Prints text or variable values.
echo -n "No newline"
Prints text or variable values.
echo "Price: $PRICE"
Prints text or variable values.
echo "Windows path: $PATH_WIN"
Prints text or variable values.
echo "He said: $QUOTE"
Prints text or variable values.
echo -e "\033[31mRed text\033[0m"
Prints text or variable values.
echo -e "\033[32mGreen text\033[0m"
Prints text or variable values.
echo -e "\033[33mYellow text\033[0m"
Prints text or variable values.
echo -e "\033[34mBlue text\033[0m"
Prints text or variable values.
echo -e "${RED}Error message${RESET}"
Prints text or variable values.
echo -e "${GREEN}Success message${RESET}"
Prints text or variable values.
echo "Git is installed"
Prints text or variable values.
command -v docker && echo "Docker available"
Prints text or variable values.
command -v git && echo "Git available"
Prints text or variable values.
command -v python3 && echo "Python 3 available"
Prints text or variable values.
cd /nonexistent || echo "Directory not found"
Prints text or variable values.
ping -c1 google.com || echo "No internet connection"
Prints text or variable values.
which python3 || echo "Python 3 not installed"
Prints text or variable values.
echo $?
Prints text or variable values.
echo "Pattern found"
Prints text or variable values.
echo "Pattern not found"
Prints text or variable values.
cd /tmp && mkdir test && cd test && touch file.txt || echo "Something failed"
Prints text or variable values.
cp important.txt backup/ && echo "Backup successful" || echo "Backup failed"
Prints text or variable values.
echo "The price is \$10"
Prints text or variable values.
echo "Path: C:\\Users\\Admin"
Prints text or variable values.
echo "Quote: \"Hello World\""
Prints text or variable values.
echo "Student: $NAME"
Prints text or variable values.
echo 'Student: $NAME'
Prints text or variable values.
echo "Course: \"$COURSE\""
Prints text or variable values.
echo "User's home is: $HOME"
Prints text or variable values.
echo 'Use $HOME for home directory'
Prints text or variable values.
mkdir testdir && echo "Directory created"
Prints text or variable values.
mkdir testdir && echo "Created" || echo "Failed"
Prints text or variable values.
cd /tmp && pwd || echo "Could not change directory"
Prints text or variable values.
cd /tmp && \
mkdir lab5 && \
cd lab5 && \
touch file1.txt file2.txt && \
ls -la || \
echo "Something went wrong"
Prints text or variable values.
echo "Welcome, $NAME, to $COURSE"
Prints text or variable values.
echo 'The variable $USER contains:' $USER
Prints text or variable values.
echo "Today is $(date +%A)"
Prints text or variable values.
echo "The user's name is '$USER' and home is '$HOME'"
Prints text or variable values.
echo 'To use variables, write: echo "$VARIABLE"'
Prints text or variable values.
echo "Command: echo 'Hello World'"
Prints text or variable values.
type grep >/dev/null && echo "grep available" || echo "grep not found"
Prints text or variable values.
which python3 && echo "Python3 found" || echo "Python3 not installed"
Prints text or variable values.
echo "Git is available at: $(command -v git)"
Prints text or variable values.
echo "Git is not installed"
Prints text or variable values.
echo "Starting"; sleep 2; echo "Done"
Prints text or variable values.
ls; wc -l *.txt; echo "Files processed"
Prints text or variable values.
touch newfile.txt && echo "File created successfully"
Prints text or variable values.
cp newfile.txt backup.txt && echo "Backup created" || echo "Backup failed"
Prints text or variable values.
rm nonexistent.txt 2>/dev/null || echo "File didn't exist"
Prints text or variable values.
cp important.txt backup/ || { echo "Backup failed!"; exit 1; }
Prints text or variable values.
echo "Process ID: $!"
Prints text or variable values.
cd /tmp && \
mkdir lab5_existing && \
cd nonexistent_dir && \
touch file.txt || \
echo "Chain failed as expected"
Prints text or variable values.
[ -f "config.txt" ] && source config.txt || echo "No config file"
Tests the stated condition and runs the following command when the condition is satisfied.
echo "Starting process $i"
Prints text or variable values.
echo "All processes completed"
Prints text or variable values.
echo "Operation failed, check operation.log"
Prints text or variable values.
echo "Started process $PID"
Prints text or variable values.
kill $PID 2>/dev/null && echo "Process terminated"
Prints text or variable values.
echo "test" && false || echo "this runs"
Prints text or variable values.
echo "test" && { false || echo "this too"; }
Prints text or variable values.
echo "=== Current Aliases ==="
Prints text or variable values.
echo "=== Directory Navigation Test ==="
Prints text or variable values.
echo "=== Background Jobs ==="
Prints text or variable values.
echo "=== Command Types ==="
Prints text or variable values.
echo "=== Variables and Quotes ==="
Prints text or variable values.
echo "Name: $NAME"
Prints text or variable values.
echo 'Literal: $NAME'
Prints text or variable values.
echo "test content" > original.txt
Prints text or variable values.
echo "Source code" > project/src/main.c
Prints text or variable values.
echo "Documentation" > project/docs/README.md
Prints text or variable values.
echo "settings" > project/config/app.conf
Prints text or variable values.
echo "temp" > project/temp.tmp
Prints text or variable values.
echo "Original content" > original.txt
Prints text or variable values.
echo "Additional content" >> hardlink.txt
Prints text or variable values.
echo "Header file" > project/src/main.h
Prints text or variable values.
echo "User manual" > project/docs/manual.txt
Prints text or variable values.
echo "database_url=localhost" > project/config/db.conf
Prints text or variable values.
echo "Build script" > project/build.sh
Prints text or variable values.
echo "Project metadata" > project/project.info
Prints text or variable values.
echo "Original directory size:"
Prints text or variable values.
echo "backup" > project/backup~
Prints text or variable values.
echo "Via soft link" >> softlink.txt
Prints text or variable values.
echo *.txt
Prints text or variable values.
ls *.txt 2>/dev/null || echo "No .txt files found"
Prints text or variable values.
find . -type l -exec sh -c 'test -e "$1" || echo "Broken: $1"' _ {} \;
Prints text or variable values.
echo "=== Globbing Test ==="
Prints text or variable values.
echo "=== Archive Test ==="
Prints text or variable values.
echo "test" > test.txt
Prints text or variable values.
echo "=== Links Test ==="
Prints text or variable values.
echo "content" > orig.txt
Prints text or variable values.
echo "=== dd Test ==="
Prints text or variable values.
echo "2024-01-15" | cut -c1-4
Prints text or variable values.
echo "Hello World" | cut -c1-5
Prints text or variable values.
echo "https://www.example.com/path" | cut -d/ -f3
Prints text or variable values.
echo "2024-01-15" | cut -d- -f1
Prints text or variable values.
echo "hello world" | tr 'a-z' 'A-Z'
Prints text or variable values.
echo "hello world" | tr '[:lower:]' '[:upper:]'
Prints text or variable values.
echo "HELLO WORLD" | tr 'A-Z' 'a-z'
Prints text or variable values.
echo "hello world" | tr ' ' '_'
Prints text or variable values.
echo "hello,world" | tr ',' ' '
Prints text or variable values.
echo "$PATH" | tr ':' '\n'
Prints text or variable values.
echo "hello world" | tr -d ' '
Prints text or variable values.
echo "abc123def" | tr -d '0-9'
Prints text or variable values.
echo "Hello123World!" | tr -d '[:digit:]'
Prints text or variable values.
echo "Hello, World!" | tr -d '[:punct:]'
Prints text or variable values.
echo "aaaabbbbcccc" | tr -s 'abc'
Prints text or variable values.
echo "file name with spaces.txt" | tr ' ' '_'
Prints text or variable values.
echo "Hello, World! 123" | tr -cd '[:alnum:]'
Prints text or variable values.
echo "hello" | tr 'a-zA-Z' 'n-za-mN-ZA-M'
Prints text or variable values.
echo "User: john@example.com" | sed 's/User: \([^@]*\)@.*/Username: \1/'
Prints text or variable values.
echo $PATH | tr ':' '\n' | wc -l
Prints text or variable values.
echo "Total records: $(wc -l < employees.csv)"
Prints text or variable values.
echo "Lowest salary:"
Prints text or variable values.
echo "Highest salary:"
Prints text or variable values.
echo "Average salary:"
Prints text or variable values.
echo "IT employees:"
Prints text or variable values.
echo "Senior employees (5+ years):"
Prints text or variable values.
wc -lwc *.txt 2>/dev/null || echo "No .txt files found"
Prints text or variable values.
echo "Hello World" | sed 's/\(.*\) \(.*\)/\2, \1/'
Prints text or variable values.
echo "line1\nline2\nline3" | sed '2d'
Prints text or variable values.
echo "apple,banana,cherry" | sed 's/,/\n/g'
Prints text or variable values.
echo "name;age,city|country" | tr ';,|' '\t' | cut -f1,3
Prints text or variable values.
echo '<a href="http://example.com">Link</a>' | grep -o 'https\?://[^"]*'
Prints text or variable values.
echo "a:b:c" | cut -d: -f2
Prints text or variable values.
echo "a:b:c" | cut -d, -f2
Prints text or variable values.
echo "Hello World" | tr 'a-z' 'A-Z'
Prints text or variable values.
echo "Hello World" | tr 'hello' 'HELLO'
Prints text or variable values.
echo -e "10\n2\n1" | sort
Prints text or variable values.
echo -e "10\n2\n1" | sort -n
Prints text or variable values.
echo "a,b,c" | awk '{print $2}'
Prints text or variable values.
echo "a,b,c" | awk -F, '{print $2}'
Prints text or variable values.
echo "=== grep Test ==="
Prints text or variable values.
echo "ERROR: test" | grep "ERROR" && echo "grep working"
Prints text or variable values.
echo "=== cut Test ==="
Prints text or variable values.
echo "a,b,c" | cut -d, -f2
Prints text or variable values.
echo "=== sort Test ==="
Prints text or variable values.
echo -e "3\n1\n2" | sort -n
Prints text or variable values.
echo "=== Pipeline Test ==="
Prints text or variable values.
echo -e "apple\nbanana\napple" | sort | uniq -c | sort -nr
Prints text or variable values.
echo "=== Text Processing ==="
Prints text or variable values.
echo "user@domain.com" | grep -o '@.*'
Prints text or variable values.
echo "Code here"
Prints text or variable values.
echo "Starting backup at $(date)"
Prints text or variable values.
echo "Hello, $name"
Prints text or variable values.
echo "You are $age years old"
Prints text or variable values.
echo "File: ${name}.txt"
Prints text or variable values.
echo "Hello $name"
Prints text or variable values.
echo 'Hello $name'
Prints text or variable values.
echo "Today is: $today"
Prints text or variable values.
echo "Users logged in: $user_count"
Prints text or variable values.
echo "My login shell: $my_shell"
Prints text or variable values.
echo "Sum: $((a + b))"
Prints text or variable values.
echo "Product: $((a * b))"
Prints text or variable values.
echo "Division: $((10 / 3))"
Prints text or variable values.
echo "Current user: $USER"
Prints text or variable values.
echo "Home directory: $HOME"
Prints text or variable values.
echo "What's your name?"
Prints text or variable values.
echo "Hello, $name!"
Prints text or variable values.
echo "Script name: $0"
Prints text or variable values.
echo "Hello $1, you are $2 years old"
Prints text or variable values.
echo "You gave $# arguments: $@"
Prints text or variable values.
echo "Usage: $0 <source> <destination>"
Prints text or variable values.
echo "Copied $source_file to $destination"
Prints text or variable values.
echo "You are an adult"
Prints text or variable values.
echo "You are a teenager"
Prints text or variable values.
echo "You are a child"
Prints text or variable values.
echo "$file is a regular file"
Prints text or variable values.
echo "Backup folder exists"
Prints text or variable values.
echo "Creating backup folder"
Prints text or variable values.
echo "No name provided"
Prints text or variable values.
echo "Welcome, administrator!"
Prints text or variable values.
echo "Please give at least one argument"
Prints text or variable values.
echo "Working age"
Prints text or variable values.
echo "System administrator"
Prints text or variable values.
echo "There is no backup folder"
Prints text or variable values.
echo "Error: file $1 does not exist"
Prints text or variable values.
echo "File found"
Prints text or variable values.
echo "I like $fruit"
Prints text or variable values.
echo "Number: $i"
Prints text or variable values.
echo "Processing: $file"
Prints text or variable values.
echo "User: $user"
Prints text or variable values.
echo "Count: $counter"
Prints text or variable values.
echo "You entered: $input"
Prints text or variable values.
echo "Bye!"
Prints text or variable values.
echo "Even number: $i"
Prints text or variable values.
echo "Counter: $i"
Prints text or variable values.
echo "Line: $line"
Prints text or variable values.
echo "Waiting for /tmp/ready.flag ..."
Prints text or variable values.
echo "Invalid"
Prints text or variable values.
echo "1) Date and time"
Prints text or variable values.
echo "2) Logged in users"
Prints text or variable values.
echo "3) Disk usage"
Prints text or variable values.
echo "Invalid choice: $choice"
Prints text or variable values.
echo "Text document"
Prints text or variable values.
echo "Image file"
Prints text or variable values.
echo "Audio file"
Prints text or variable values.
echo "Unknown file type"
Prints text or variable values.
echo "Usage: $0 <folder>"
Prints text or variable values.
echo "Error: $folder is not a directory"
Prints text or variable values.
echo "Backup created: $backup_file"
Prints text or variable values.
echo "$ext files: $count"
Prints text or variable values.
echo "$(date '+%H:%M:%S') - $1"
Prints text or variable values.
echo "Text content" > file1.txt
Prints text or variable values.
echo "More text" > file2.txt
Prints text or variable values.
echo "PDF content" > document1.pdf
Prints text or variable values.
echo "Image data" > image1.jpg
Prints text or variable values.
echo "Testing file_checker.sh with different targets:"
Prints text or variable values.
echo "content" > content_file.txt
Prints text or variable values.
echo '#!/bin/bash' > test_script.sh
Prints text or variable values.
echo 'echo "Hello"' >> test_script.sh
Prints text or variable values.
echo "Today is $current_date"
Prints text or variable values.
echo "Exit code: $?"
Prints text or variable values.
[ -f "$file" ] && echo "File exists" || echo "File doesn't exist"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -r "$file" ] && echo "File is readable"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -w "$file" ] && echo "File is writable"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -x "$file" ] && echo "File is executable"
Tests the stated condition and runs the following command when the condition is satisfied.
echo "=== Testing Scripts ==="
Prints text or variable values.
echo "✓ greeting.sh is executable"
Prints text or variable values.
echo "✗ greeting.sh is not executable"
Prints text or variable values.
echo "✓ count_files.sh is executable"
Prints text or variable values.
echo "✗ count_files.sh is not executable"
Prints text or variable values.
echo "✓ file_checker.sh is executable"
Prints text or variable values.
echo "✗ file_checker.sh is not executable"
Prints text or variable values.
echo "✓ system_monitor.sh is executable"
Prints text or variable values.
echo "✗ system_monitor.sh is not executable"
Prints text or variable values.
echo
Prints text or variable values.
echo "=== Script Line Counts ==="
Prints text or variable values.
echo "=== Quick Functionality Test ==="
Prints text or variable values.
echo "Testing file_checker.sh with current directory:"
Prints text or variable values.
echo "alias ll='ls -la'" >> ~/.bashrc
Prints text or variable values.
echo "export EDITOR=nano" >> ~/.bashrc
Prints text or variable values.
echo "alice:alice123" | sudo chpasswd
Prints text or variable values.
echo "bob:bob123" | sudo chpasswd
Prints text or variable values.
echo "charlie:charlie123" | sudo chpasswd
Prints text or variable values.
echo "Creating custom sudo rule for charlie..."
Prints text or variable values.
echo "=== Additional sudo Configuration Examples ==="
Prints text or variable values.
echo "=== Comprehensive Security Audit ==="
Prints text or variable values.
echo "1. Password Policy Check:"
Prints text or variable values.
echo "2. Account Status:"
Prints text or variable values.
echo "3. Login Shell Analysis:"
Prints text or variable values.
echo "4. User ID Analysis:"
Prints text or variable values.
echo "Users with UID < 1000 (system users):"
Prints text or variable values.
echo "Users with UID >= 1000 (regular users):"
Prints text or variable values.
echo "5. Home Directory Check:"
Prints text or variable values.
echo "Users without home directories:"
Prints text or variable values.
echo "6. Group Membership Analysis:"
Prints text or variable values.
echo "Users in multiple groups:"
Prints text or variable values.
echo "$user: $(groups "$user" 2>/dev/null)"
Prints text or variable values.
echo "7. Sudo Access Audit:"
Prints text or variable values.
echo "Users with sudo access:"
Prints text or variable values.
echo "8. File Permission Check:"
Prints text or variable values.
echo "Checking critical file permissions:"
Prints text or variable values.
echo "9. SSH Key Check:"
Prints text or variable values.
echo "Users with SSH keys:"
Prints text or variable values.
echo "$user: $key_count SSH public keys"
Prints text or variable values.
echo "10. Recent Security Events:"
Prints text or variable values.
echo "Recent sudo usage:"
Prints text or variable values.
echo "Recent SSH connections:"
Prints text or variable values.
echo "=== User Management Verification ==="
Prints text or variable values.
echo "Test users exist:"
Prints text or variable values.
echo "✓ $user exists"
Prints text or variable values.
echo "✗ $user missing"
Prints text or variable values.
echo "Groups exist:"
Prints text or variable values.
echo "✓ $group exists"
Prints text or variable values.
echo "✗ $group missing"
Prints text or variable values.
echo "Group memberships:"
Prints text or variable values.
echo "Alice groups: $(groups alice 2>/dev/null || echo 'N/A')"
Prints text or variable values.
echo "Bob groups: $(groups bob 2>/dev/null || echo 'N/A')"
Prints text or variable values.
echo "Charlie groups: $(groups charlie 2>/dev/null || echo 'N/A')"
Prints text or variable values.
echo "Sudo access:"
Prints text or variable values.
getent group sudo | grep -q alice && echo "✓ Alice has sudo" || echo "✗ Alice no sudo"
Prints text or variable values.
getent group sudo | grep -q bob && echo "✓ Bob has sudo" || echo "✗ Bob no sudo"
Prints text or variable values.
echo "To clean up test users and groups, run: ./cleanup_users.sh"
Prints text or variable values.
echo "umask 077" >> ~/.bashrc
Prints text or variable values.
echo "=== Security Audit Report: $(date) ==="
Prints text or variable values.
echo "=== SUID files in /usr ==="
Prints text or variable values.
echo "=== World-writable files in /home ==="
Prints text or variable values.
echo "=== Files without an existing owner ==="
Prints text or variable values.
echo "=== Large files (>100MB) in /home ==="
Prints text or variable values.
echo "=== System files changed in the last 24 hours ==="
Prints text or variable values.
echo "=== Audit complete ==="
Prints text or variable values.
echo "Top secret information" > private/secret.txt
Prints text or variable values.
echo "Team collaboration file" > shared/team.txt
Prints text or variable values.
echo "Public documentation" > public/readme.txt
Prints text or variable values.
echo "=== Permission Verification ==="
Prints text or variable values.
echo "Private directory contents:"
Prints text or variable values.
echo "Shared directory contents:"
Prints text or variable values.
echo "Public directory contents:"
Prints text or variable values.
echo "=== Access Testing ==="
Prints text or variable values.
echo "Reading private file as owner:"
Prints text or variable values.
echo "Reading public file:"
Prints text or variable values.
echo "=== Numeric Permissions ==="
Prints text or variable values.
echo "=== Creating Test User for Access Testing ==="
Prints text or variable values.
echo "Test user created successfully"
Prints text or variable values.
echo "Testing access as testuser:"
Prints text or variable values.
sudo -u testuser cat private/secret.txt 2>&1 || echo "Expected: Permission denied for private file"
Prints text or variable values.
sudo -u testuser cat public/readme.txt 2>&1 && echo "Success: Public file accessible"
Prints text or variable values.
echo "Test user cleaned up"
Prints text or variable values.
echo "Cannot create test user (sudo required), skipping access tests"
Prints text or variable values.
echo "=== Additional Permission Examples ==="
Prints text or variable values.
echo "Permissions reset to original values"
Prints text or variable values.
echo "=== Setting up Shared Project Directory ==="
Prints text or variable values.
sudo groupadd developers 2>/dev/null || echo "Developers group already exists"
Prints text or variable values.
echo "=== Testing SGID Functionality ==="
Prints text or variable values.
echo "Test content" > test_file.txt
Prints text or variable values.
echo "=== Setting up Sticky Bit Directory ==="
Prints text or variable values.
echo "=== Testing Sticky Bit ==="
Prints text or variable values.
echo "User 1 content" > user1_file.txt
Prints text or variable values.
echo "Sticky bit prevents users from deleting others' files"
Prints text or variable values.
echo "=== Additional Special Permissions ==="
Prints text or variable values.
echo '#!/bin/bash' > test_suid.sh
Prints text or variable values.
echo 'echo "Running as: $(whoami)"' >> test_suid.sh
Prints text or variable values.
echo 'echo "Real user: $USER"' >> test_suid.sh
Prints text or variable values.
echo "=== Special Permission Summary ==="
Prints text or variable values.
echo "SUID (4000): Runs with file owner's privileges"
Prints text or variable values.
echo "SGID (2000): Runs with file group's privileges (files) or inherits group (directories)"
Prints text or variable values.
echo "Sticky (1000): Only file owner can delete files in directory"
Prints text or variable values.
echo '#!/bin/bash' > sgid_script.sh
Prints text or variable values.
echo 'echo "Group ID: $(id -g)"' >> sgid_script.sh
Prints text or variable values.
echo "=== Creating Test Environment ==="
Prints text or variable values.
echo "This is a text document" > ~/find_lab/docs/file1.txt
Prints text or variable values.
echo "#!/bin/bash" > ~/find_lab/scripts/script1.sh
Prints text or variable values.
echo "echo 'Hello World'" >> ~/find_lab/scripts/script1.sh
Prints text or variable values.
echo "Error: Database connection failed" > ~/find_lab/logs/error.log
Prints text or variable values.
echo "INFO: Application started" > ~/find_lab/logs/app.log
Prints text or variable values.
echo "Test environment created:"
Prints text or variable values.
echo "=== Basic find Commands ==="
Prints text or variable values.
echo "All .txt files:"
Prints text or variable values.
echo "Executable files:"
Prints text or variable values.
echo "Files with content:"
Prints text or variable values.
echo "Empty files:"
Prints text or variable values.
echo "Regular files only:"
Prints text or variable values.
echo "Directories only:"
Prints text or variable values.
echo "=== Advanced find Commands ==="
Prints text or variable values.
echo "Detailed listing of .log files:"
Prints text or variable values.
echo "Content of .log files:"
Prints text or variable values.
echo "Text files larger than 10 bytes:"
Prints text or variable values.
echo "Files with 755 permissions:"
Prints text or variable values.
echo "Files writable by owner:"
Prints text or variable values.
echo "=== Time-based Searches ==="
Prints text or variable values.
echo "Files modified in last minute:"
Prints text or variable values.
echo "Files modified in last hour:"
Prints text or variable values.
echo "Files older than 1 day:"
Prints text or variable values.
echo "Files accessed today:"
Prints text or variable values.
echo "=== Complex find Operations ==="
Prints text or variable values.
echo "Setting executable permissions on shell scripts:"
Prints text or variable values.
echo "Backing up log files:"
Prints text or variable values.
echo "Number of .txt files:"
Prints text or variable values.
echo "Files with sizes:"
Prints text or variable values.
find . -type f -exec echo "{} : $(stat -c%s {} 2>/dev/null || echo 0) bytes" \;
Prints text or variable values.
echo "Files sorted by size:"
Prints text or variable values.
echo "=== Using find with xargs ==="
Prints text or variable values.
echo "File types using xargs:"
Prints text or variable values.
echo "Safe xargs with unusual filenames:"
Prints text or variable values.
echo "Total lines in all .txt files:"
Prints text or variable values.
echo "=== Boolean Operations ==="
Prints text or variable values.
echo "Files ending in .txt OR .log:"
Prints text or variable values.
echo "Executable .sh files:"
Prints text or variable values.
echo "Files NOT ending in .txt:"
Prints text or variable values.
echo "Large executable files OR small text files:"
Prints text or variable values.
echo "=== Security Audit ==="
Prints text or variable values.
echo "SUID files in /usr:"
Prints text or variable values.
echo "SGID files in /usr:"
Prints text or variable values.
echo "Files with both SUID and SGID:"
Prints text or variable values.
echo "World-writable files in /tmp:"
Prints text or variable values.
echo "World-writable directories without sticky bit:"
Prints text or variable values.
echo "Files with no owner in /home:"
Prints text or variable values.
echo "Files with no group:"
Prints text or variable values.
echo "=== Critical File Permissions ==="
Prints text or variable values.
echo "Important system files:"
Prints text or variable values.
echo "SSH daemon configuration:"
Prints text or variable values.
echo "Crontab files:"
Prints text or variable values.
echo "=== umask Settings ==="
Prints text or variable values.
echo "Current umask: $(umask)"
Prints text or variable values.
echo "Current umask (symbolic): $(umask -S)"
Prints text or variable values.
echo "Files created with current umask:"
Prints text or variable values.
echo "umask 022 creates files with 644 permissions"
Prints text or variable values.
echo "umask 002 creates files with 664 permissions"
Prints text or variable values.
echo "umask 077 creates files with 600 permissions"
Prints text or variable values.
echo "=== Advanced Security Checks ==="
Prints text or variable values.
echo "Large files in /tmp (over 100MB):"
Prints text or variable values.
echo "Recently modified files in /etc (last 7 days):"
Prints text or variable values.
echo "Files with 777 permissions (potential security risk):"
Prints text or variable values.
echo "Hidden files in /home directories:"
Prints text or variable values.
echo "Executable files in /tmp:"
Prints text or variable values.
echo "Files with capabilities:"
Prints text or variable values.
echo "=== Security Report Summary ==="
Prints text or variable values.
echo "Security report saved to security_report.txt"
Prints text or variable values.
echo "=== Access Control Lists (ACL) ==="
Prints text or variable values.
echo "Test content" > acl_test.txt
Prints text or variable values.
setfacl -m u:alice:rw acl_test.txt 2>/dev/null || echo "ACL not supported or user alice doesn't exist"
Prints text or variable values.
getfacl acl_test.txt 2>/dev/null || echo "ACL not supported"
Prints text or variable values.
echo "=== Extended Attributes ==="
Prints text or variable values.
echo "=== SELinux Security Context ==="
Prints text or variable values.
ls -Z selinux_test.txt 2>/dev/null || echo "SELinux context not available"
Prints text or variable values.
echo "=== Lab Verification ==="
Prints text or variable values.
echo "Permission lab directory:"
Prints text or variable values.
echo "✓ Permission lab directory exists"
Prints text or variable values.
echo "✗ Permission lab directory missing"
Prints text or variable values.
echo "Find lab directory:"
Prints text or variable values.
echo "✓ Find lab directory exists"
Prints text or variable values.
echo "✗ Find lab directory missing"
Prints text or variable values.
echo "Special permissions test:"
Prints text or variable values.
echo "✓ Shared project directory exists"
Prints text or variable values.
echo "✗ Shared project directory missing"
Prints text or variable values.
echo "Security audit files:"
Prints text or variable values.
echo "✓ Security report generated"
Prints text or variable values.
echo "✗ Security report missing"
Prints text or variable values.
echo "To clean up lab files:"
Prints text or variable values.
echo "rm -rf ~/permission_lab ~/find_lab"
Prints text or variable values.
echo "sudo rm -rf /opt/shared_project"
Prints text or variable values.
echo "rm -f security_report.txt"
Prints text or variable values.
echo "Backed up $dir"
Prints text or variable values.
echo -e "${GREEN}[INFO]${NC} $1"
Prints text or variable values.
echo -e "${YELLOW}[WARN]${NC} $1"
Prints text or variable values.
echo -e "${RED}[ERROR]${NC} $1"
Prints text or variable values.
echo "$user:password123" | chpasswd
Prints text or variable values.
echo "webadmin:webpass123" | chpasswd
Prints text or variable values.
echo "*/5 * * * * /usr/local/bin/system-monitor.sh" | crontab -
Prints text or variable values.
echo "0 2 * * * /usr/local/bin/daily-backup.sh" >> /var/spool/cron/crontabs/root
Prints text or variable values.
echo "=== Linux System Setup Report ==="
Prints text or variable values.
echo "Generated: $(date)"
Prints text or variable values.
echo "=== System Information ==="
Prints text or variable values.
echo "=== Users and Groups ==="
Prints text or variable values.
echo "Regular users:"
Prints text or variable values.
echo "Groups:"
Prints text or variable values.
echo "=== Services Status ==="
Prints text or variable values.
echo "=== Network Information ==="
Prints text or variable values.
echo "=== Disk Usage ==="
Prints text or variable values.
echo "=== Memory Usage ==="
Prints text or variable values.
echo "=== Setup Complete ==="
Prints text or variable values.
echo "=================================="
Prints text or variable values.
echo "=== SYSTEM INFORMATION ==="
Prints text or variable values.
echo "Hostname: $(hostname)"
Prints text or variable values.
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
Prints text or variable values.
echo "Kernel: $(uname -r)"
Prints text or variable values.
echo "Uptime: $(uptime -p)"
Prints text or variable values.
echo "=== RESOURCE USAGE ==="
Prints text or variable values.
echo "CPU Usage:"
Prints text or variable values.
echo "Memory Usage:"
Prints text or variable values.
echo "Disk Usage:"
Prints text or variable values.
echo "=== NETWORK ==="
Prints text or variable values.
echo "IP Addresses:"
Prints text or variable values.
echo "Active Connections:"
Prints text or variable values.
echo "=== USER ACTIVITY ==="
Prints text or variable values.
echo "Logged in users: $(who | wc -l)"
Prints text or variable values.
echo "=== SERVICE STATUS ==="
Prints text or variable values.
echo "$service: ✓ Running"
Prints text or variable values.
echo "$service: ✗ Stopped"
Prints text or variable values.
echo "=== RECENT SYSTEM EVENTS ==="
Prints text or variable values.
echo "Last 5 logins:"
Prints text or variable values.
echo "Dashboard updated: $(date)"
Prints text or variable values.
echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
Prints text or variable values.
echo "Usage: setup_user_environment <username> [full_name]"
Prints text or variable values.
echo "User $username created"
Prints text or variable values.
echo "Usage: $0 <username> [full_name]"
Prints text or variable values.
echo "Example: $0 john 'John Doe'"
Prints text or variable values.
echo "Testing system dashboard..."
Prints text or variable values.
echo "For continuous monitoring, run: ./system_dashboard.sh -c"
Prints text or variable values.
echo "Usage: $0 [-h] [-d] [-s] [-t task]"
Prints text or variable values.
echo "Invalid option: -$OPTARG" >&2
Prints text or variable values.
echo "Testing maintenance script (safe version)..."
Prints text or variable values.
echo "Creating sample user setup..."
Prints text or variable values.
echo "Sample user file created. To test:"
Prints text or variable values.
echo "sudo ./user_environment_setup.sh single testuser \"Test User\" \"IT\""
Prints text or variable values.
echo "=== Lab 11 Completed Successfully ==="
Prints text or variable values.
echo "Created scripts:"
Prints text or variable values.
echo "1. system_dashboard.sh - System monitoring dashboard"
Prints text or variable values.
echo "2. system_maintenance.sh - Automated maintenance (requires sudo)"
Prints text or variable values.
echo "3. system_maintenance_test.sh - Safe test version"
Prints text or variable values.
echo "4. user_environment_setup.sh - User environment setup (requires sudo)"
Prints text or variable values.
echo "5. test_environment_setup.sh - Safe test version"
Prints text or variable values.
echo "6. integration_test.sh - Test all components"
Prints text or variable values.
echo "7. cleanup_labs.sh - Clean up test files"
Prints text or variable values.
echo "To run cleanup: ./cleanup_labs.sh"
Prints text or variable values.
echo "Done" >> listing.txt
Prints text or variable values.
echo $(hostname)
Prints text or variable values.
echo "Shell: $(basename $SHELL)"
Prints text or variable values.
echo "$(date): started" >> log.txt
Prints text or variable values.
echo $name
Prints text or variable values.
echo "Hello, ${name}!"
Prints text or variable values.
echo "First argument: $1"
Prints text or variable values.
echo "Total arguments: $#"
Prints text or variable values.
echo "No arguments given."
Prints text or variable values.
echo "Verbose mode"
Prints text or variable values.
echo "--- end of list ---" >> etcfiles.txt
Prints text or variable values.
echo "$(ps -e --no-headers | wc -l)@$(basename $SHELL)@$(hostname)" >> ~/processinfo.txt
Prints text or variable values.
echo "$USER:$(date +%Y-%m-%d):$(ls /etc | wc -l)" >> ~/sysinfo.txt
Prints text or variable values.
echo "alias mygrep='grep -i --color'" >> ~/.bashrc
Prints text or variable values.
echo "Error: too many arguments."
Prints text or variable values.
echo "Hello, $1!"
Prints text or variable values.
echo "Hello, World!"
Prints text or variable values.
echo "Error: no argument provided."
Prints text or variable values.
echo "Argument received: $1"
Prints text or variable values.
echo "Error: exactly one argument required."
Prints text or variable values.
echo "${naam}#${tijdslot}#${datum}#${timestamp}" >> "$LOGFILE"
Prints text or variable values.
echo "Log file cleared."
Prints text or variable values.
echo "Error: Incorrect usage. No arguments provided or too many arguments."
Prints text or variable values.
echo "Invalid option! Use -l to view recent entries or -d to clear the log file."
Prints text or variable values.

=== env ===
env
Displays or sets environment variables for a command.
env | grep MY_VAR
Displays or sets environment variables for a command.
env | head -20
Displays or sets environment variables for a command.
env | grep MY_COURSE
Displays or sets environment variables for a command.
env | grep VAR_NAME
Displays or sets environment variables for a command.

=== exit ===
cp important.txt backup/ || { echo "Backup failed!"; exit 1; }
Ends the current shell or script.
exit 1
Ends the current shell or script.
exit 0
Ends the current shell or script.
exit
Ends the current shell or script.

=== export ===
export MY_GLOBAL_VAR="Available everywhere"
Marks variables for inheritance by child processes.
export MY_VAR
Marks variables for inheritance by child processes.
export DB_HOST="localhost"
Marks variables for inheritance by child processes.
export DB_PORT="5432"
Marks variables for inheritance by child processes.
export DB_NAME="myapp"
Marks variables for inheritance by child processes.
export DB_USER="developer"
Marks variables for inheritance by child processes.
export DB_PASSWORD="dev_password"
Marks variables for inheritance by child processes.
export API_KEY="your_api_key_here"
Marks variables for inheritance by child processes.
export NODE_ENV="development"
Marks variables for inheritance by child processes.
export PATH="/new/directory:$PATH"
Marks variables for inheritance by child processes.
export PATH="$PATH:/new/directory"
Marks variables for inheritance by child processes.
export PATH=".:$PATH"
Marks variables for inheritance by child processes.
export EDITOR=nano
Marks variables for inheritance by child processes.
export BROWSER=firefox
Marks variables for inheritance by child processes.
export PATH="$HOME/bin:$PATH"
Marks variables for inheritance by child processes.
export PS1='\u@\h:\w\$ '
Marks variables for inheritance by child processes.
export MY_COURSE
Marks variables for inheritance by child processes.
export PATH="$HOME/mybin:$PATH"
Marks variables for inheritance by child processes.
export GLOBAL_VAR="Everywhere"
Marks variables for inheritance by child processes.
export MY_EXPORTED="Exported"
Marks variables for inheritance by child processes.
export MY_VAR="visible for child processes"
Marks variables for inheritance by child processes.

=== faillock ===
sudo faillock --user username
Displays or resets failed-login records.
sudo faillock --user username --reset
Displays or resets failed-login records.

=== false ===
echo "test" && false || echo "this runs"
Returns a failure status.
echo "test" && { false || echo "this too"; }
Returns a failure status.

=== fg ===
fg %1
Resumes a stopped job in the foreground.

=== file ===
file filename.txt
Identifies a file type.
file linkname
Identifies a file type.
file softlink.txt
Identifies a file type.
file *.file *.dat
Identifies a file type.
file hardlink.txt
Identifies a file type.
file="/etc/passwd"
Identifies a file type.
if [ -f "$file" ]; then
Identifies a file type.
for file in *.txt; do
Identifies a file type.
file="test.txt"
Identifies a file type.
[ -f "$file" ] && echo "File exists" || echo "File doesn't exist"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -r "$file" ] && echo "File is readable"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -w "$file" ] && echo "File is writable"
Tests the stated condition and runs the following command when the condition is satisfied.
[ -x "$file" ] && echo "File is executable"
Tests the stated condition and runs the following command when the condition is satisfied.

=== file_checker.sh ===
./file_checker.sh count_files.sh
Runs the file_checker.sh shell-script example.
./file_checker.sh .
Runs the file_checker.sh shell-script example.
./file_checker.sh nonexistent
Runs the file_checker.sh shell-script example.
./file_checker.sh empty_file.txt
Runs the file_checker.sh shell-script example.
./file_checker.sh content_file.txt
Runs the file_checker.sh shell-script example.
./file_checker.sh link_file.txt
Runs the file_checker.sh shell-script example.
./file_checker.sh . | head -10
Runs the file_checker.sh shell-script example.

=== find ===
find / -name "*.txt" > found.txt 2> errors.txt
Searches for files and directories by criteria.
find /home \
-name "*.txt" \
-type f \
-exec grep -l "pattern" {} \;
Searches for files and directories by criteria.
find . -inum $(stat -c %i original.txt)
Searches for files and directories by criteria.
find . -inum 123456
Searches for files and directories by criteria.
tree project/ || find project/ -type f | sort
Searches for files and directories by criteria.
tree restore_test/ || find restore_test/ -type f | sort
Searches for files and directories by criteria.
find . -name "*.log" -mtime +7 -exec rm {} \;
Searches for files and directories by criteria.
find /usr/bin -type l -exec ls -la {} \; | head -10
Searches for files and directories by criteria.
find . -type f -links +1
Searches for files and directories by criteria.
find . -type l -exec test ! -e {} \; -print
Searches for files and directories by criteria.
find . -type l -exec sh -c 'test -e "$1" || echo "Broken: $1"' _ {} \;
Searches for files and directories by criteria.
find /var/log -type f -size +10M 2>/dev/null | head -5
Searches for files and directories by criteria.
find /var/log -name "*.log" -exec grep -l "ERROR" {} \; 2>/dev/null | head -5
Searches for files and directories by criteria.
find /home -type f -perm -002 -ls 2>/dev/null
Searches for files and directories by criteria.
find /usr -perm -4000 2>/dev/null
Searches for files and directories by criteria.
find /usr -perm -2000 2>/dev/null
Searches for files and directories by criteria.
find / -type d -perm -1000 2>/dev/null
Searches for files and directories by criteria.
find /home -name "notes.txt"
Searches for files and directories by criteria.
find . -name "*.txt"
Searches for files and directories by criteria.
find /home -name "file.txt"
Searches for files and directories by criteria.
find /home -iname "FILE.TXT"
Searches for files and directories by criteria.
find /home -name "*.txt"
Searches for files and directories by criteria.
find /home -name "test?.log"
Searches for files and directories by criteria.
find /home /tmp -name "*.conf"
Searches for files and directories by criteria.
find /var/log -type f -name "*.log"
Searches for files and directories by criteria.
find ~ -type d -name "backup*"
Searches for files and directories by criteria.
find /home -size +100M
Searches for files and directories by criteria.
find /home -size +10M -size -100M
Searches for files and directories by criteria.
find /home -size -1024c
Searches for files and directories by criteria.
find /tmp -empty
Searches for files and directories by criteria.
find /home -mtime -7
Searches for files and directories by criteria.
find /home -mtime +30
Searches for files and directories by criteria.
find /tmp -mmin -60
Searches for files and directories by criteria.
find /home -user alice
Searches for files and directories by criteria.
find /opt -group developers
Searches for files and directories by criteria.
find / -nouser 2>/dev/null
Searches for files and directories by criteria.
find /var/log -type f -name "*.log" -size +1M
Searches for files and directories by criteria.
find ~ -type f -mtime -1 -name "*.sh"
Searches for files and directories by criteria.
find /home -perm -002 -type f
Searches for files and directories by criteria.
find /usr -perm -4000 -type f
Searches for files and directories by criteria.
find ~ -executable -type f
Searches for files and directories by criteria.
find /tmp -name "*.tmp" -exec rm {} \;
Searches for files and directories by criteria.
find /tmp -name "*.tmp" -delete
Searches for files and directories by criteria.
find /home -name "*.bak" -exec rm {} \;
Searches for files and directories by criteria.
find /tmp -name "*.tmp" -ok rm {} \;
Searches for files and directories by criteria.
find /home -name "*.txt" -exec ls -l {} +
Searches for files and directories by criteria.
find /var/log -name "*.log" -mtime +30 -delete
Searches for files and directories by criteria.
find /home -name "*.conf" -printf "%p %s bytes\n"
Searches for files and directories by criteria.
find ~/find_lab -name "*.txt"
Searches for files and directories by criteria.
find ~/find_lab -executable -type f
Searches for files and directories by criteria.
find ~/find_lab -size +0c
Searches for files and directories by criteria.
find ~/find_lab -name "*.log" -exec ls -la {} \;
Searches for files and directories by criteria.
find ~/find_lab -mmin -1
Searches for files and directories by criteria.
find ~/find_lab -name "*.sh" -exec chmod 755 {} \;
Searches for files and directories by criteria.
sudo find /usr -perm -4000 -type f 2>/dev/null | head -10
Searches for files and directories by criteria.
find /tmp -perm -002 -type f 2>/dev/null | head -10
Searches for files and directories by criteria.
sudo find /home -nouser 2>/dev/null
Searches for files and directories by criteria.
find /usr -perm -4000 -type f 2>/dev/null
Searches for files and directories by criteria.
find /home -perm -002 -type f 2>/dev/null | head -20
Searches for files and directories by criteria.
find /home -nouser 2>/dev/null
Searches for files and directories by criteria.
find /home -size +100M -exec ls -lh {} \; 2>/dev/null
Searches for files and directories by criteria.
find /etc -mtime -1 -type f 2>/dev/null
Searches for files and directories by criteria.
tree ~/find_lab 2>/dev/null || find ~/find_lab -type f | sort
Searches for files and directories by criteria.
find $(pwd) -name "*.txt"
Searches for files and directories by criteria.
find . -executable -type f
Searches for files and directories by criteria.
find . -type f -perm -111
Searches for files and directories by criteria.
find . -size +0c
Searches for files and directories by criteria.
find . -size 0
Searches for files and directories by criteria.
find . -type f | wc -l
Searches for files and directories by criteria.
find . -type d
Searches for files and directories by criteria.
find . -name "*.log" -exec ls -la {} \;
Searches for files and directories by criteria.
find . -name "*.log" -exec echo "=== {} ===" \; -exec cat {} \;
Searches for files and directories by criteria.
find . -name "*.txt" -size +10c
Searches for files and directories by criteria.
find . -type f -perm 755
Searches for files and directories by criteria.
find . -type f -perm -u+w
Searches for files and directories by criteria.
find . -type f -mmin -1
Searches for files and directories by criteria.
find . -type f -mtime -1
Searches for files and directories by criteria.
find . -type f -mtime +1
Searches for files and directories by criteria.
find . -type f -atime 0
Searches for files and directories by criteria.
find . -name "*.sh" -exec chmod 755 {} \;
Searches for files and directories by criteria.
find . -name "*.sh" -exec ls -la {} \;
Searches for files and directories by criteria.
find . -name "*.log" -exec cp {} backup/ \;
Searches for files and directories by criteria.
find . -name "*.txt" | wc -l
Searches for files and directories by criteria.
find . -type f -exec echo "{} : $(stat -c%s {} 2>/dev/null || echo 0) bytes" \;
Searches for files and directories by criteria.
find . -type f -exec stat -c "%s %n" {} \; | sort -n
Searches for files and directories by criteria.
find . -type f | xargs file
Searches for files and directories by criteria.
find . -type f -print0 | xargs -0 ls -la | head -5
Searches for files and directories by criteria.
find . -name "*.txt" | xargs wc -l
Searches for files and directories by criteria.
find . \( -name "*.txt" -o -name "*.log" \)
Searches for files and directories by criteria.
find . -name "*.sh" -executable
Searches for files and directories by criteria.
find . -type f ! -name "*.txt"
Searches for files and directories by criteria.
find . \( -type f -executable -size +50c \) -o \( -name "*.txt" -size -100c \)
Searches for files and directories by criteria.
sudo find /usr -perm -2000 -type f 2>/dev/null | head -10
Searches for files and directories by criteria.
sudo find /usr -perm -6000 -type f 2>/dev/null
Searches for files and directories by criteria.
find /tmp -type d -perm -002 ! -perm -1000 2>/dev/null
Searches for files and directories by criteria.
sudo find /home -nouser 2>/dev/null | head -5
Searches for files and directories by criteria.
sudo find /home -nogroup 2>/dev/null | head -5
Searches for files and directories by criteria.
find /tmp -type f -size +100M 2>/dev/null | head -5
Searches for files and directories by criteria.
sudo find /etc -type f -mtime -7 2>/dev/null | head -10
Searches for files and directories by criteria.
find /home -type f -perm 777 2>/dev/null | head -5
Searches for files and directories by criteria.
sudo find /home -name ".*" -type f 2>/dev/null | head -10
Searches for files and directories by criteria.
find /tmp -type f -executable 2>/dev/null | head -5
Searches for files and directories by criteria.
sudo find /usr -type f -exec getcap {} \; 2>/dev/null | grep -v "=" | head -5
Searches for files and directories by criteria.
find ~/find_lab -type f | wc -l | xargs echo "Files created:"
Searches for files and directories by criteria.
find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 -delete
Searches for files and directories by criteria.
find /var/www/html -type d -exec chmod 755 {} \;
Searches for files and directories by criteria.
find /tmp -type f -atime +7 -delete
Searches for files and directories by criteria.
find /var/tmp -type f -atime +7 -delete
Searches for files and directories by criteria.
find /home -perm -002 -type f > /tmp/world_writable_files.txt
Searches for files and directories by criteria.
find <start-path> [options]
Searches for files and directories by criteria.
find /etc -type f -size 16c 2>/dev/null
Searches for files and directories by criteria.
find /etc -inum 98765
Searches for files and directories by criteria.
find /var/log -type f -size +1M 2>/dev/null
Searches for files and directories by criteria.
find /etc 2>/dev/null
Searches for files and directories by criteria.
find /etc 2> errors.txt
Searches for files and directories by criteria.
find /etc -type f 2>/dev/null | wc -l
Searches for files and directories by criteria.
find ~/mydir -type f -exec chmod 644 {} \;
Searches for files and directories by criteria.
find ~ -maxdepth 1 -type f -name '[A-Z]*.txt'
Searches for files and directories by criteria.
find /boot -type f -name '*.cfg' 2>/dev/null
Searches for files and directories by criteria.
find /etc -type f 2> find_errors.txt
Searches for files and directories by criteria.
find /etc -name "*.conf" 2>/dev/null | tee conf_files.txt | wc -l
Searches for files and directories by criteria.
find /boot -type f 2>/dev/null | sed 's/.*\.//' | sort | uniq -c | sort -nr
Searches for files and directories by criteria.
find /var/log -type f 2>/dev/null | wc -l
Searches for files and directories by criteria.
find ~/project -type f -exec chmod 644 {} \;
Searches for files and directories by criteria.

=== free ===
free -h
Displays memory and swap usage.
free -h | grep '^Mem:' | awk '{printf "Used: %s/%s (%.1f%%)\n", $3, $2, ($3/$2)*100}'
Displays memory and swap usage.
free | awk 'NR==2{printf "%.2f%%\n", $3*100/$2 }' | grep -E '(9[0-9]|100)' && log "WARNING: High memory usage"
Displays memory and swap usage.

=== getent ===
getent passwd alice
Looks up records in configured system databases.
getent group sudo
Looks up records in configured system databases.
getent group developers
Looks up records in configured system databases.
getent group
Looks up records in configured system databases.
getent group groupname
Looks up records in configured system databases.
getent passwd alice | cut -d: -f7
Looks up records in configured system databases.
getent passwd charlie | cut -d: -f7
Looks up records in configured system databases.
getent group | grep -E "(developers|testers|project-alpha)"
Looks up records in configured system databases.
getent group testers
Looks up records in configured system databases.
getent group project-alpha
Looks up records in configured system databases.
getent group admin 2>/dev/null
Looks up records in configured system databases.
getent group sudo | cut -d: -f4 | tr ',' '\n'
Looks up records in configured system databases.
if getent group "$group" >/dev/null 2>&1; then
Looks up records in configured system databases.
getent group sudo | grep -q alice && echo "✓ Alice has sudo" || echo "✗ Alice no sudo"
Looks up records in configured system databases.
getent group sudo | grep -q bob && echo "✓ Bob has sudo" || echo "✗ Bob no sudo"
Looks up records in configured system databases.
getent group developers webadmin
Looks up records in configured system databases.

=== getfacl ===
getfacl acl_test.txt 2>/dev/null || echo "ACL not supported"
Displays file access-control lists.

=== getopts ===
while getopts "hdst:" opt; do
Parses command-line options in a shell script.

=== git ===
if command -v git > /dev/null; then
Runs Git version-control operations.
command -v git && echo "Git available"
Runs Git version-control operations.
command -v git
Runs Git version-control operations.
if command -v git >/dev/null; then
Runs Git version-control operations.
git --version
Runs Git version-control operations.

=== gpasswd ===
sudo gpasswd -A alice developers
Manages group membership and group passwords.
sudo gpasswd -M alice,bob developers
Manages group membership and group passwords.

=== greet.sh ===
./greet.sh Alice 25
Runs the greet.sh shell-script example.

=== greeting.sh ===
./greeting.sh
Runs the greeting.sh shell-script example.

=== grep ===
grep --help
Displays usage information and available options for grep.
ls -la | grep -E "(bin|etc|home|usr|var|tmp)"
Searches text for matching patterns.
env | grep MY_VAR
Searches text for matching patterns.
history | grep keyword
Searches text for matching patterns.
env | grep MY_COURSE
Searches text for matching patterns.
set | grep VAR_NAME
Searches text for matching patterns.
env | grep VAR_NAME
Searches text for matching patterns.
echo $PATH | grep mybin
Searches text for matching patterns.
alias psg='ps aux | grep'
Searches text for matching patterns.
grep "pattern" file.txt
Searches text for matching patterns.
cat file.txt | \
grep "pattern" | \
sort | \
uniq -c | \
sort -nr
Searches text for matching patterns.
alias | grep -E '^(ll|h)='
Searches text for matching patterns.
tar -tzf clean_project.tar.gz | grep -E '\.(tmp|~)$'
Searches text for matching patterns.
stat original.txt hardlink.txt | grep Size
Searches text for matching patterns.
cat /etc/passwd | grep bash | cut -d: -f1 | sort
Searches text for matching patterns.
grep "error" /var/log/syslog
Searches text for matching patterns.
ls -l /etc | grep "conf"
Searches text for matching patterns.
grep -i "error" logfile.txt
Searches text for matching patterns.
grep -v "^#" config.txt
Searches text for matching patterns.
grep -c "bash" /etc/passwd
Searches text for matching patterns.
grep -n "root" /etc/passwd
Searches text for matching patterns.
grep -e "ERROR" -e "WARNING" file.txt
Searches text for matching patterns.
grep -A 3 "pattern" file.txt
Searches text for matching patterns.
grep -B 3 "pattern" file.txt
Searches text for matching patterns.
grep -C 3 "pattern" file.txt
Searches text for matching patterns.
grep -F "192.168.1.1" file.txt
Searches text for matching patterns.
grep "^start" file.txt
Searches text for matching patterns.
grep "end$" file.txt
Searches text for matching patterns.
grep "^$" file.txt
Searches text for matching patterns.
grep "[0-9]" file.txt
Searches text for matching patterns.
grep "[A-Z]" file.txt
Searches text for matching patterns.
grep -E "colou?r" file.txt
Searches text for matching patterns.
grep -E "(ERROR|WARNING)" file.txt
Searches text for matching patterns.
grep -E "^[0-9]{1,3}\." file.txt
Searches text for matching patterns.
grep "colou\?r" file.txt
Searches text for matching patterns.
grep "ERROR\|WARNING" file.txt
Searches text for matching patterns.
grep "Failed password" /var/log/auth.log
Searches text for matching patterns.
grep -i "error" /var/log/syslog
Searches text for matching patterns.
grep -rn "TODO" ~/code/
Searches text for matching patterns.
grep -n -e "TODO" -e "FIXME" *.py
Searches text for matching patterns.
grep -v "^#" /etc/ssh/sshd_config | grep -v "^$"
Searches text for matching patterns.
grep "error" log.txt | wc -l
Searches text for matching patterns.
grep "ERROR" log.txt | cut -d' ' -f4 | sort | uniq -c
Searches text for matching patterns.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c | sort -nr | head -3
Searches text for matching patterns.
grep "404" access.log
Searches text for matching patterns.
grep "404" access.log | cut -d' ' -f1
Searches text for matching patterns.
grep "404" access.log | cut -d' ' -f1 | sort
Searches text for matching patterns.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c
Searches text for matching patterns.
grep -v "^#" data.csv |
grep -v "^$" |
Searches text for matching patterns.
grep "/bin/bash$" /etc/passwd | cut -d: -f1 | sort
Searches text for matching patterns.
grep "^$(date +%F)" /var/log/syslog | grep -i "error" | wc -l
Searches text for matching patterns.
grep "ERROR" sample.log
Searches text for matching patterns.
grep -i "error" sample.log
Searches text for matching patterns.
grep -n "INFO" sample.log
Searches text for matching patterns.
grep -c "2024-01-15" sample.log
Searches text for matching patterns.
grep -v "INFO" sample.log
Searches text for matching patterns.
grep "^2024" sample.log
Searches text for matching patterns.
grep "completed$" sample.log
Searches text for matching patterns.
grep -E "(ERROR|WARNING)" sample.log
Searches text for matching patterns.
cut -d, -f3 employees.csv | grep -v "Salary"
Searches text for matching patterns.
grep -v "^Name" employees.csv |
grep -o '[a-zA-Z0-9._%+-]\+@[a-zA-Z0-9.-]\+\.[a-zA-Z]\{2,\}' mixed_data.txt
Searches text for matching patterns.
grep -o 'ID: [0-9]\+' mixed_data.txt |
grep "Username:"
Searches text for matching patterns.
ps aux | grep -v "^USER" | sort -k4 -nr | head -5
Searches text for matching patterns.
grep -v "^USER" |
df -h | grep -v "^Filesystem" |
Searches text for matching patterns.
grep '^root:' /etc/passwd
Searches text for matching patterns.
grep -c '/bin/bash$' /etc/passwd
Searches text for matching patterns.
grep -v 'nologin' /etc/passwd
Searches text for matching patterns.
grep -in 'ubuntu' /etc/os-release
Searches text for matching patterns.
grep '^VERSION' /etc/os-release | cut -d= -f2
Searches text for matching patterns.
grep -w "User" sample.log
Searches text for matching patterns.
grep -l "ERROR" sample.log
Searches text for matching patterns.
grep -A 1 "ERROR" sample.log
Searches text for matching patterns.
grep -B 1 "ERROR" sample.log
Searches text for matching patterns.
grep -C 1 "ERROR" sample.log
Searches text for matching patterns.
grep "10:3[0-5]" sample.log
Searches text for matching patterns.
grep -E "\b[A-Z]{4,}\b" sample.log
Searches text for matching patterns.
grep -E "User (login|logout)" sample.log
Searches text for matching patterns.
grep -v "^Name" employees.csv | \
cut -d, -f2 | \
sort | \
uniq -c | \
sort -nr
Searches text for matching patterns.
grep -v "^Name" employees.csv | awk -F, '{print $2}' | sort | uniq -c | sort -nr
Searches text for matching patterns.
grep -v "^Name" employees.csv | \
cut -d, -f3 | \
sort -n | \
tail -3
Searches text for matching patterns.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | head -1
Searches text for matching patterns.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | tail -1
Searches text for matching patterns.
grep -v "^Name" employees.csv | cut -d, -f3 | \
awk '{sum+=$1; count++} END {printf "%.2f\n", sum/count}'
Searches text for matching patterns.
grep ",IT," employees.csv | cut -d, -f1,3
Searches text for matching patterns.
grep -v "^Name" employees.csv | awk -F, '$4 >= 5 {print $1, $4}'
Searches text for matching patterns.
grep -oE '[^[:space:]]+@[^[:space:]]+' mixed_data.txt
Searches text for matching patterns.
grep -o '@[a-zA-Z0-9.-]\+\.[a-zA-Z]\{2,\}' mixed_data.txt | sort | uniq -c
Searches text for matching patterns.
grep -o 'ID: [0-9]\+' mixed_data.txt | \
cut -d' ' -f2 | \
sort -n
Searches text for matching patterns.
sed 's/User: \([^@]*\)@.*/Username: \1/' mixed_data.txt | \
grep "Username:"
Searches text for matching patterns.
ps aux | \
grep -v "^USER" | \
awk '{print $4, $11}' | \
sort -nr | \
head -10
Searches text for matching patterns.
df -h | grep -v "^Filesystem" | \
sort -k5 -nr | \
head -5
Searches text for matching patterns.
df -h | grep -E '[0-9]+%' | awk '{gsub(/%/, "", $5); if($5 > 90) print $1 " is critically full at " $5 "%"}'
Searches text for matching patterns.
grep "^host=" config.ini | cut -d= -f2
Searches text for matching patterns.
echo '<a href="http://example.com">Link</a>' | grep -o 'https\?://[^"]*'
Searches text for matching patterns.
grep -i "pattern" file.txt
Searches text for matching patterns.
grep -F "pattern" file.txt
Searches text for matching patterns.
echo "ERROR: test" | grep "ERROR" && echo "grep working"
Searches text for matching patterns.
echo "user@domain.com" | grep -o '@.*'
Searches text for matching patterns.
grep "/bin/bash\|/bin/sh" /etc/passwd
Searches text for matching patterns.
cut -d: -f1,3 /etc/passwd | grep ":0$"
Searches text for matching patterns.
sudo cut -d: -f1,2 /etc/shadow | grep ":$"
Searches text for matching patterns.
sudo grep "Failed password" /var/log/auth.log | tail -10
Searches text for matching patterns.
grep username /etc/passwd
Searches text for matching patterns.
grep -E "(alice|bob|charlie)" /etc/passwd
Searches text for matching patterns.
ls -la /home/ | grep -E "(alice|bob|charlie)"
Searches text for matching patterns.
sudo cat /etc/shadow | grep alice
Searches text for matching patterns.
getent group | grep -E "(developers|testers|project-alpha)"
Searches text for matching patterns.
grep -E "(developers|testers|project-alpha)" /etc/group
Searches text for matching patterns.
sudo tail -10 /var/log/auth.log | grep sudo
Searches text for matching patterns.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd
Searches text for matching patterns.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd | wc -l
Searches text for matching patterns.
grep -E "^(sudo|admin|wheel):" /etc/group
Searches text for matching patterns.
sudo grep "sudo:" /var/log/auth.log | tail -5
Searches text for matching patterns.
sudo grep "sshd.*Accepted" /var/log/auth.log | tail -5
Searches text for matching patterns.
getent group sudo | grep -q alice && echo "✓ Alice has sudo" || echo "✗ Alice no sudo"
Searches text for matching patterns.
getent group sudo | grep -q bob && echo "✓ Bob has sudo" || echo "✗ Bob no sudo"
Searches text for matching patterns.
locate /etc/ | grep ssh
Searches text for matching patterns.
sudo find /usr -type f -exec getcap {} \; 2>/dev/null | grep -v "=" | head -5
Searches text for matching patterns.
mount | grep $(df . | tail -1 | awk '{print $1}')
Searches text for matching patterns.
ps aux | grep username
Searches text for matching patterns.
lsof | grep deleted
Searches text for matching patterns.
ip addr show | grep "inet " | head -3
Searches text for matching patterns.
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
Searches text for matching patterns.
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'
Searches text for matching patterns.
free -h | grep '^Mem:' | awk '{printf "Used: %s/%s (%.1f%%)\n", $3, $2, ($3/$2)*100}'
Searches text for matching patterns.
ip addr show | grep "inet " | awk '{print $2}' | head -3
Searches text for matching patterns.
df -h | grep -E '(9[0-9]%|100%)' && log "WARNING: High disk usage detected"
Searches text for matching patterns.
free | awk 'NR==2{printf "%.2f%%\n", $3*100/$2 }' | grep -E '(9[0-9]|100)' && log "WARNING: High memory usage"
Searches text for matching patterns.
ls /etc | grep "conf"
Searches text for matching patterns.
ps aux | grep bash | wc -l
Searches text for matching patterns.
grep "error" file.txt
Searches text for matching patterns.
grep -i "error" file.txt
Searches text for matching patterns.
grep -v "error" file.txt
Searches text for matching patterns.
grep -c "error" file.txt
Searches text for matching patterns.
grep -m 1 "error" file.txt
Searches text for matching patterns.
grep -n "error" file.txt
Searches text for matching patterns.
grep "bash" /etc/passwd | cut -d':' -f1
Searches text for matching patterns.
grep "^root" /etc/passwd | cut -d':' -f6
Searches text for matching patterns.
grep -i "error" app.log | wc -l
Searches text for matching patterns.
grep -m 1 -i "error" /var/log/dpkg.log
Searches text for matching patterns.
grep -v "nologin" /etc/passwd
Searches text for matching patterns.
grep "/bin/bash" /etc/passwd | cut -d':' -f6
Searches text for matching patterns.
grep -v ':$' /etc/group | cut -d':' -f1
Searches text for matching patterns.
grep -i "error" /var/log/dpkg.log | wc -l
Searches text for matching patterns.
grep -ci "error" /var/log/dpkg.log
Searches text for matching patterns.

=== groupadd ===
sudo groupadd developers
Creates a group account.
sudo groupadd -g 2000 projectx
Creates a group account.
sudo groupadd -r servicegroup
Creates a group account.
sudo groupadd testers
Creates a group account.
sudo groupadd project-alpha
Creates a group account.
sudo groupadd developers 2>/dev/null || echo "Developers group already exists"
Creates a group account.
groupadd -f developers
Creates a group account.
groupadd -f webadmin
Creates a group account.

=== groupmod ===
sudo groupmod -n newname oldname
Changes a group account.
sudo groupmod -g 2500 groupname
Changes a group account.

=== groups ===
uid=1000(student) gid=1000(student) groups=1000(student),27(sudo)
Displays the group memberships of a user.
groups
Displays the group memberships of a user.
groups alice
Displays the group memberships of a user.
groups bob
Displays the group memberships of a user.
groups charlie
Displays the group memberships of a user.
groups username
Displays the group memberships of a user.

=== gunzip ===
gunzip file.txt.gz
Decompresses gzip files.
gunzip -k file.txt.gz
Decompresses gzip files.
sudo gunzip -c /backup/disk_image.img.gz | dd of=/dev/sda bs=4M
Decompresses gzip files.

=== gzip ===
gzip file.txt
Compresses files using gzip.
gzip -k file.txt
Compresses files using gzip.
gzip *.txt
Compresses files using gzip.
sudo dd if=/dev/sda bs=4M | gzip > /backup/disk_image.img.gz
Compresses files using gzip.

=== head ===
head filename.txt
Displays the beginning of a file or input stream.
head -20 filename.txt
Displays the beginning of a file or input stream.
ls | head -20
Displays the beginning of a file or input stream.
env | head -20
Displays the beginning of a file or input stream.
printenv | head -20
Displays the beginning of a file or input stream.
echo $PATH | tr ':' '\n' | head -5
Displays the beginning of a file or input stream.
ls /usr/bin | head -10
Displays the beginning of a file or input stream.
hexdump -C random.dat | head -5
Displays the beginning of a file or input stream.
head -c 100 1MB.file | hexdump -C
Displays the beginning of a file or input stream.
find /usr/bin -type l -exec ls -la {} \; | head -10
Displays the beginning of a file or input stream.
cat /etc/passwd | tee users_backup.txt | head -5
Displays the beginning of a file or input stream.
du -sh * | sort -hr | head -5
Displays the beginning of a file or input stream.
ls -l | sort -k5 -nr | head -5
Displays the beginning of a file or input stream.
ps aux | sort -k4 -nr | head -5
Displays the beginning of a file or input stream.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c | sort -nr | head -3
Displays the beginning of a file or input stream.
head -10
Displays the beginning of a file or input stream.
head -20 > word_frequency.txt
Displays the beginning of a file or input stream.
ps aux | sort -k4 -nr | head -5 | tr -s ' ' | cut -d' ' -f4,11
Displays the beginning of a file or input stream.
ps aux | head -n 1
Displays the beginning of a file or input stream.
ps aux | grep -v "^USER" | sort -k4 -nr | head -5
Displays the beginning of a file or input stream.
head -5
Displays the beginning of a file or input stream.
cut -d: -f1 /etc/passwd | head -5
Displays the beginning of a file or input stream.
cut -d: -f1,6 /etc/passwd | head -3
Displays the beginning of a file or input stream.
cut -d: -f1 /etc/passwd | cut -c1-3 | head -5
Displays the beginning of a file or input stream.
cut -d: -f1 /etc/passwd | head -5 | tr 'a-z' 'A-Z'
Displays the beginning of a file or input stream.
cut -d: -f1 /etc/passwd | head -5 | tr '[:lower:]' '[:upper:]'
Displays the beginning of a file or input stream.
sort -t: -k3 -n /etc/passwd | cut -d: -f1,3 | head -5
Displays the beginning of a file or input stream.
head -1 employees.csv && tail -n +2 employees.csv | cut -d, -f1,3
Displays the beginning of a file or input stream.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | head -1
Displays the beginning of a file or input stream.
ps aux --sort=-%mem | head -6
Displays the beginning of a file or input stream.
ps aux --sort=-%cpu | head -6
Displays the beginning of a file or input stream.
ps aux | \
grep -v "^USER" | \
awk '{print $4, $11}' | \
sort -nr | \
head -10
Displays the beginning of a file or input stream.
last | head -10
Displays the beginning of a file or input stream.
df -h | grep -v "^Filesystem" | \
sort -k5 -nr | \
head -5
Displays the beginning of a file or input stream.
du -sh /* 2>/dev/null | sort -hr | head -10
Displays the beginning of a file or input stream.
find /var/log -type f -size +10M 2>/dev/null | head -5
Displays the beginning of a file or input stream.
find /var/log -name "*.log" -exec grep -l "ERROR" {} \; 2>/dev/null | head -5
Displays the beginning of a file or input stream.
./file_checker.sh . | head -10
Displays the beginning of a file or input stream.
sudo -V | head -5
Displays the beginning of a file or input stream.
sudo find /usr -perm -4000 -type f 2>/dev/null | head -10
Displays the beginning of a file or input stream.
find /tmp -perm -002 -type f 2>/dev/null | head -10
Displays the beginning of a file or input stream.
find /home -perm -002 -type f 2>/dev/null | head -20
Displays the beginning of a file or input stream.
find . -type f -print0 | xargs -0 ls -la | head -5
Displays the beginning of a file or input stream.
sudo find /usr -perm -2000 -type f 2>/dev/null | head -10
Displays the beginning of a file or input stream.
sudo find /home -nouser 2>/dev/null | head -5
Displays the beginning of a file or input stream.
sudo find /home -nogroup 2>/dev/null | head -5
Displays the beginning of a file or input stream.
ls -la /var/spool/cron/crontabs/* 2>/dev/null | head -3
Displays the beginning of a file or input stream.
find /tmp -type f -size +100M 2>/dev/null | head -5
Displays the beginning of a file or input stream.
sudo find /etc -type f -mtime -7 2>/dev/null | head -10
Displays the beginning of a file or input stream.
find /home -type f -perm 777 2>/dev/null | head -5
Displays the beginning of a file or input stream.
sudo find /home -name ".*" -type f 2>/dev/null | head -10
Displays the beginning of a file or input stream.
find /tmp -type f -executable 2>/dev/null | head -5
Displays the beginning of a file or input stream.
sudo find /usr -type f -exec getcap {} \; 2>/dev/null | grep -v "=" | head -5
Displays the beginning of a file or input stream.
ls -la ~/permission_lab/ | head -5
Displays the beginning of a file or input stream.
ps aux --sort=-%cpu | head -10
Displays the beginning of a file or input stream.
ps aux --sort=-%mem | head -10
Displays the beginning of a file or input stream.
cat /etc/os-release | head -5
Displays the beginning of a file or input stream.
ip addr show | grep "inet " | head -3
Displays the beginning of a file or input stream.
df -h | head -5
Displays the beginning of a file or input stream.
ip addr show | grep "inet " | awk '{print $2}' | head -3
Displays the beginning of a file or input stream.
head -n 5 file.txt
Displays the beginning of a file or input stream.
ls -lS /var/log | head -n 11
Displays the beginning of a file or input stream.

=== hello-world.sh ===
./hello-world.sh
Runs the hello-world.sh shell-script example.

=== hello.sh ===
./hello.sh
Runs the hello.sh shell-script example.

=== hexdump ===
hexdump -C random.dat | head -5
Displays file data in hexadecimal or other formats.
head -c 100 1MB.file | hexdump -C
Displays file data in hexadecimal or other formats.

=== history ===
history
Displays or searches the shell command history.
history 10
Displays or searches the shell command history.
history -c
Displays or searches the shell command history.
history | grep keyword
Displays or searches the shell command history.
history | tail -5
Displays or searches the shell command history.
history | tail -10
Displays or searches the shell command history.

=== host ===
host google.com
Looks up DNS information for a host.

=== hostname ===
done < /etc/hostname
Displays or sets the system hostname.

=== htop ===
htop
Interactively monitors processes and resource use.

=== id ===
id
Displays user and group identifiers.
id alice
Displays user and group identifiers.
id username
Displays user and group identifiers.
id bob
Displays user and group identifiers.
if id "$user" >/dev/null 2>&1; then
Displays user and group identifiers.
if ! id "$user" &>/dev/null; then
Displays user and group identifiers.
if ! id "webadmin" &>/dev/null; then
Displays user and group identifiers.
if ! id "$username" &>/dev/null; then
Displays user and group identifiers.

=== ifconfig ===
ifconfig
Displays or configures network interfaces.

=== info ===
info command
Opens GNU Info documentation.

=== integration_test.sh ===
./integration_test.sh
Runs the integration_test.sh shell-script example.

=== interactive.sh ===
./interactive.sh
Runs the interactive.sh shell-script example.

=== iostat ===
iostat 1
Reports CPU and input/output statistics.
iostat -x 1 10
Reports CPU and input/output statistics.

=== ip ===
ip addr show
Displays or configures network interfaces and routes.
ip a
Displays or configures network interfaces and routes.
ip route show
Displays or configures network interfaces and routes.
sudo ip addr add 192.168.1.100/24 dev eth0
Displays or configures network interfaces and routes.
sudo ip route add default via 192.168.1.1
Displays or configures network interfaces and routes.
sudo ip link set eth0 up
Displays or configures network interfaces and routes.
sudo ip link set eth0 down
Displays or configures network interfaces and routes.
ip addr show | grep "inet " | head -3
Displays or configures network interfaces and routes.
ip addr show | grep "inet " | awk '{print $2}' | head -3
Displays or configures network interfaces and routes.

=== jobs ===
jobs
Lists jobs started by the current shell.
jobs -l
Lists jobs started by the current shell.

=== journalctl ===
sudo journalctl
Displays logs collected by systemd-journald.
sudo journalctl -u ssh
Displays logs collected by systemd-journald.
sudo journalctl -f
Displays logs collected by systemd-journald.
sudo journalctl --since "1 hour ago"
Displays logs collected by systemd-journald.

=== kill ===
kill $PID 2>/dev/null && echo "Process terminated"
Sends a signal to a process.
kill PID
Sends a signal to a process.
kill -9 PID
Sends a signal to a process.
kill -STOP PID
Sends a signal to a process.
kill -CONT PID
Sends a signal to a process.

=== killall ===
killall firefox
Sends a signal to processes by name.

=== last ===
last | head -10
Displays recent login records.
last
Displays recent login records.
last username
Displays recent login records.
last -n 20
Displays recent login records.
last -n 5
Displays recent login records.

=== less ===
less filename.txt
Views text one screen at a time.

=== ln ===
ln original.txt hardlink.txt
Creates hard links or symbolic links.
ln -s original.txt softlink.txt
Creates hard links or symbolic links.
ln -s /path/to/directory linkname
Creates hard links or symbolic links.
ln -s ../config/app.conf current_config
Creates hard links or symbolic links.
ln original.txt link1.txt link2.txt
Creates hard links or symbolic links.
ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/
Creates hard links or symbolic links.
ln -s /opt/java/jdk-11 /opt/java/current
Creates hard links or symbolic links.
ln important.txt backup_hardlink.txt
Creates hard links or symbolic links.
ln -s ~/Documents/Projects ~/Desktop/Projects
Creates hard links or symbolic links.
ln -s /var/log/application.log ~/current.log
Creates hard links or symbolic links.
ln -s ../links_test ../test_link
Creates hard links or symbolic links.
ln -s /etc/passwd system_passwd
Creates hard links or symbolic links.
ln -s nonexistent.txt broken_link
Creates hard links or symbolic links.
ln orig.txt hard.txt
Creates hard links or symbolic links.
ln -s orig.txt soft.txt
Creates hard links or symbolic links.
ln -s content_file.txt link_file.txt
Creates hard links or symbolic links.
ln -s /bin/bash ~/myShell
Creates hard links or symbolic links.
ln -s $(which bash) ~/myShell
Creates hard links or symbolic links.
ln /etc/hostname ~/backup.conf
Creates hard links or symbolic links.

=== local ===
local username="$1"
Declares a variable local to a shell function.
local fullname="$2"
Declares a variable local to a shell function.

=== locate ===
locate bash
Finds paths using the locate database.
locate passwd
Finds paths using the locate database.
locate -i readme
Finds paths using the locate database.
locate -n 10 ".conf"
Finds paths using the locate database.
locate -e filename
Finds paths using the locate database.
locate /etc/ | grep ssh
Finds paths using the locate database.
locate filename
Finds paths using the locate database.

=== log ===
log() {
Records or displays log information in the example script.
log "Starting system maintenance"
Records or displays log information in the example script.
log "System updates completed"
Records or displays log information in the example script.
log "Cleaning temporary files"
Records or displays log information in the example script.
log "Temporary file cleanup completed"
Records or displays log information in the example script.
log "Rotating logs"
Records or displays log information in the example script.
log "Log rotation completed"
Records or displays log information in the example script.
log "Running security scan"
Records or displays log information in the example script.
log "WARNING: World-writable files found"
Records or displays log information in the example script.
log "Backing up configurations"
Records or displays log information in the example script.
log "Configuration backup completed"
Records or displays log information in the example script.
log "Performing system health check"
Records or displays log information in the example script.
df -h | grep -E '(9[0-9]%|100%)' && log "WARNING: High disk usage detected"
Records or displays log information in the example script.
free | awk 'NR==2{printf "%.2f%%\n", $3*100/$2 }' | grep -E '(9[0-9]|100)' && log "WARNING: High memory usage"
Records or displays log information in the example script.
log "Maintenance completed"
Records or displays log information in the example script.
log "INFO" "Maintenance report generated: $report_file"
Records or displays log information in the example script.
log "INFO" "Starting automated system maintenance"
Records or displays log information in the example script.
log "SUCCESS" "Automated maintenance completed successfully"
Records or displays log information in the example script.
log "INFO" "Debug mode enabled"
Records or displays log information in the example script.

=== logrotate ===
sudo logrotate -f /etc/logrotate.conf
Rotates, compresses, and manages log files.
logrotate -f /etc/logrotate.conf
Rotates, compresses, and manages log files.

=== loop_examples.sh ===
./loop_examples.sh
Runs the loop_examples.sh shell-script example.

=== ls ===
ls
Lists directory contents and file details.
ls -la
Lists directory contents and file details.
ls -l
Lists directory contents and file details.
ls --help
Lists directory contents and file details.
ls -lh
Lists directory contents and file details.
ls | head -20
Lists directory contents and file details.
ls | wc -l
Lists directory contents and file details.
ls -la backup/
Lists directory contents and file details.
ls -a
Lists directory contents and file details.
ls -lah
Lists directory contents and file details.
ls -la | grep -E "(bin|etc|home|usr|var|tmp)"
Lists directory contents and file details.
ls backup/
Lists directory contents and file details.
ls /target/path
Lists directory contents and file details.
ls ../relative/path
Lists directory contents and file details.
ls -l /path/to/command
Lists directory contents and file details.
command -v ls
Lists directory contents and file details.
ls -la hello.sh
Lists directory contents and file details.
ls /nonexistent
Lists directory contents and file details.
ls /nonexistent 2> error.txt
Lists directory contents and file details.
ls -la /proc/$$/fd
Lists directory contents and file details.
ls > directory_listing.txt
Lists directory contents and file details.
ls /nonexistent 2> errors.txt
Lists directory contents and file details.
ls > /dev/null
Lists directory contents and file details.
ls /nonexistent 2> /dev/null
Lists directory contents and file details.
ls "Program Files"
Lists directory contents and file details.
\ls
Lists directory contents and file details.
/bin/ls
Lists directory contents and file details.
pwd; ls; date
Lists directory contents and file details.
cd /tmp; ls; pwd
Lists directory contents and file details.
cd /tmp && ls
Lists directory contents and file details.
ls /home
Lists directory contents and file details.
ls -la &&
Lists directory contents and file details.
ls file\ with\ spaces.txt
Lists directory contents and file details.
cd /tmp && \
mkdir lab5 && \
cd lab5 && \
touch file1.txt file2.txt && \
ls -la || \
echo "Something went wrong"
Lists directory contents and file details.
ls /usr/bin | head -10
Lists directory contents and file details.
ls; wc -l *.txt; echo "Files processed"
Lists directory contents and file details.
ls *
Lists directory contents and file details.
ls *.txt
Lists directory contents and file details.
ls *.pdf
Lists directory contents and file details.
ls *.jpg
Lists directory contents and file details.
ls test*
Lists directory contents and file details.
ls backup*
Lists directory contents and file details.
ls *config*
Lists directory contents and file details.
ls *2024*
Lists directory contents and file details.
ls file?.txt
Lists directory contents and file details.
ls test?
Lists directory contents and file details.
ls ?.conf
Lists directory contents and file details.
ls file??.txt
Lists directory contents and file details.
ls file[123].txt
Lists directory contents and file details.
ls [abc]*
Lists directory contents and file details.
ls file[0-9].txt
Lists directory contents and file details.
ls [A-Z]*
Lists directory contents and file details.
ls [a-z]*
Lists directory contents and file details.
ls [0-9a-f]*
Lists directory contents and file details.
ls [!0-9]*
Lists directory contents and file details.
ls file[!a-c].txt
Lists directory contents and file details.
ls +(*.txt|*.doc)
Lists directory contents and file details.
ls @(*.jpg|*.png)
Lists directory contents and file details.
ls *(backup)
Lists directory contents and file details.
ls ?(test)*.txt
Lists directory contents and file details.
ls !(*.tmp)
Lists directory contents and file details.
ls */*.txt
Lists directory contents and file details.
ls **/*.txt
Lists directory contents and file details.
ls **/*.py
Lists directory contents and file details.
ls *-01-*
Lists directory contents and file details.
ls *.conf
Lists directory contents and file details.
ls /etc/*.conf
Lists directory contents and file details.
ls *.{jpg,jpeg,png,gif}
Lists directory contents and file details.
ls *.log
Lists directory contents and file details.
ls /var/log/*.log
Lists directory contents and file details.
ls -l /dev/sd*
Lists directory contents and file details.
ls -l /dev/nvme*
Lists directory contents and file details.
ls -li file*
Lists directory contents and file details.
ls -i file.txt
Lists directory contents and file details.
ls -li directory/
Lists directory contents and file details.
ls -li original.txt hardlink.txt
Lists directory contents and file details.
ls -li original.txt softlink.txt
Lists directory contents and file details.
ls file[1-5].txt
Lists directory contents and file details.
ls *{1,5}*
Lists directory contents and file details.
ls *.{txt,log}
Lists directory contents and file details.
ls file[!1-3].txt
Lists directory contents and file details.
ls *{jpg,png}
Lists directory contents and file details.
ls */*.c
Lists directory contents and file details.
ls **/*
Lists directory contents and file details.
ls -lh project.tar*
Lists directory contents and file details.
ls -li
Lists directory contents and file details.
ls -lh *.file
Lists directory contents and file details.
ls file[13579].txt
Lists directory contents and file details.
ls *[0-9][0-9]*
Lists directory contents and file details.
ls ???.txt
Lists directory contents and file details.
ls */*.{md,txt}
Lists directory contents and file details.
ls -lh project.zip
Lists directory contents and file details.
ls -li original.txt
Lists directory contents and file details.
ls -la softlink.txt
Lists directory contents and file details.
ls -la ../test_link
Lists directory contents and file details.
ls **/*.{py,sh} 2>/dev/null | wc -l
Lists directory contents and file details.
ls *.txt 2>/dev/null || echo "No .txt files found"
Lists directory contents and file details.
ls *.txt | wc -l
Lists directory contents and file details.
ls file[1-3].* | wc -l
Lists directory contents and file details.
ls -lh test.dat
Lists directory contents and file details.
ls -l | tee output.txt
Lists directory contents and file details.
ls -l | tee file1.txt file2.txt
Lists directory contents and file details.
ls -la | tee directory_listing.txt | wc -l
Lists directory contents and file details.
ls -l /etc | grep "conf"
Lists directory contents and file details.
ls -l /etc/passwd | tr -s ' ' | cut -d' ' -f5,9
Lists directory contents and file details.
ls /etc | wc -l
Lists directory contents and file details.
ls -l | sort -k5 -nr | head -5
Lists directory contents and file details.
ls -l /etc/passwd /etc/group /etc/hostname | tr -s ' ' | cut -d' ' -f5,9
Lists directory contents and file details.
ls /etc > /dev/null
Lists directory contents and file details.
ls /does-not-exist
Lists directory contents and file details.
ls -A /etc/skel
Lists directory contents and file details.
ls -ld /home/username
Lists directory contents and file details.
ls -l problematic_file
Lists directory contents and file details.
ls -la /home/ | grep -E "(alice|bob|charlie)"
Lists directory contents and file details.
ls -la /etc/passwd /etc/shadow /etc/group /etc/sudoers
Lists directory contents and file details.
ls -l file.txt
Lists directory contents and file details.
ls -ld directory/
Lists directory contents and file details.
ls -l /usr/bin/passwd
Lists directory contents and file details.
ls -ld /opt/project
Lists directory contents and file details.
ls -ld /tmp
Lists directory contents and file details.
ls -ld test_file test_dir
Lists directory contents and file details.
time ls -la /etc
Lists directory contents and file details.
ls -la private/ shared/ public/
Lists directory contents and file details.
sudo -u testuser ls /tmp/permission_lab/private
Lists directory contents and file details.
ls -la test_file.txt
Lists directory contents and file details.
ls -ld ~/temp_shared
Lists directory contents and file details.
ls -la /etc/passwd /etc/shadow /etc/sudoers
Lists directory contents and file details.
ls -la test_umask_*
Lists directory contents and file details.
ls -l /etc/passwd /etc/shadow /etc/sudoers
Lists directory contents and file details.
ls -ld /home/* /tmp
Lists directory contents and file details.
ls -la private/
Lists directory contents and file details.
ls -la shared/
Lists directory contents and file details.
ls -la public/
Lists directory contents and file details.
ls -la restrictive_file.txt
Lists directory contents and file details.
ls -la standard_file.txt
Lists directory contents and file details.
ls -la shared/team.txt private/secret.txt
Lists directory contents and file details.
ls -ld /opt/shared_project
Lists directory contents and file details.
ls -ld test_subdir
Lists directory contents and file details.
ls -la user1_file.txt
Lists directory contents and file details.
ls -la test_suid.sh
Lists directory contents and file details.
ls -la sgid_script.sh combined_file
Lists directory contents and file details.
ls -la /etc/passwd /etc/shadow /etc/group /etc/sudoers 2>/dev/null
Lists directory contents and file details.
ls -la /etc/ssh/sshd_config
Lists directory contents and file details.
ls -la /etc/crontab 2>/dev/null
Lists directory contents and file details.
ls -la /var/spool/cron/crontabs/* 2>/dev/null | head -3
Lists directory contents and file details.
ls -Z selinux_test.txt 2>/dev/null || echo "SELinux context not available"
Lists directory contents and file details.
ls -la filename
Lists directory contents and file details.
ls -la script.sh
Lists directory contents and file details.
ls -la ~/permission_lab/ | head -5
Lists directory contents and file details.
ls -lha /usr/share
Lists directory contents and file details.
ls -li /tmp
Lists directory contents and file details.
ls -la /etc | sort -k5 -n
Lists directory contents and file details.
ls /etc > listing.txt
Lists directory contents and file details.
ls /etc | grep "conf"
Lists directory contents and file details.
ls -la /usr/share | tee listing.txt | sort -k5 -n
Lists directory contents and file details.
ls -l /tmp | sort -k5 -n
Lists directory contents and file details.
ls -l /tmp | sort -k5 -rn
Lists directory contents and file details.
ls -ltr /tmp | tail -n +2
Lists directory contents and file details.
ls -li /etc
Lists directory contents and file details.
ls -la /usr/share | tee details.txt | sort -k5 -n
Lists directory contents and file details.
ls /etc > etcfiles.txt
Lists directory contents and file details.
ls -lS /var/log | head -n 11
Lists directory contents and file details.
ls /usr/bin | wc -l
Lists directory contents and file details.
ls -l /var/log | sort -k5 -rn
Lists directory contents and file details.
ls -li ~/backup.conf /etc/hostname
Lists directory contents and file details.

=== lsblk ===
lsblk
Lists block devices and their partitions.
lsblk -f
Lists block devices and their partitions.
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT
Lists block devices and their partitions.

=== lsof ===
lsof | grep deleted
Lists open files and the processes using them.
lsof -p PID
Lists open files and the processes using them.

=== man ===
man ls
Displays a command manual page.
man cp
Displays a command manual page.
man mv
Displays a command manual page.
man chmod
Displays a command manual page.
man -k copy
Displays a command manual page.
man ls > ls-manual.txt
Displays a command manual page.
man 5 passwd
Displays a command manual page.
man 1 passwd
Displays a command manual page.
man command_name
Displays a command manual page.
man -k keyword
Displays a command manual page.
man command
Displays a command manual page.

=== mkdir ===
mkdir dirname
Creates directories.
mkdir project
Creates directories.
mkdir -p path/to/nested/directories
Creates directories.
mkdir -p project/src/main/java
Creates directories.
mkdir linux_practice
Creates directories.
mkdir backup
Creates directories.
mkdir test_dir
Creates directories.
mkdir ~/mybin
Creates directories.
mkdir test; cd test; touch file.txt
Creates directories.
mkdir backup && cp file.txt backup/
Creates directories.
cd /tmp && mkdir test && cd test && touch file.txt || echo "Something failed"
Creates directories.
mkdir "My Documents"
Creates directories.
mkdir testdir && echo "Directory created"
Creates directories.
mkdir testdir && echo "Created" || echo "Failed"
Creates directories.
cd /tmp && \
mkdir lab5 && \
cd lab5 && \
touch file1.txt file2.txt && \
ls -la || \
echo "Something went wrong"
Creates directories.
mkdir -p test/deep/directory
Creates directories.
cd /tmp && \
mkdir lab5_existing && \
cd nonexistent_dir && \
touch file.txt || \
echo "Chain failed as expected"
Creates directories.
mkdir -p project/{src,docs,tests}/{2023,2024}
Creates directories.
mkdir globbing_test && cd globbing_test
Creates directories.
mkdir {src,docs,test}
Creates directories.
mkdir archive_test && cd archive_test
Creates directories.
mkdir -p project/{src,docs,config}
Creates directories.
mkdir restore_test
Creates directories.
mkdir links_test && cd links_test
Creates directories.
mkdir dd_test && cd dd_test
Creates directories.
mkdir extract_tar && tar -xf project.tar -C extract_tar/
Creates directories.
mkdir extract_bz2 && tar -xjf project.tar.bz2 -C extract_bz2/
Creates directories.
mkdir extract_zip && unzip project.zip -d extract_zip/
Creates directories.
mkdir temp_test && cd temp_test
Creates directories.
mkdir temp_archive && cd temp_archive
Creates directories.
mkdir temp_links && cd temp_links
Creates directories.
mkdir "$HOME/backup"
Creates directories.
mkdir -p "$backup_dir"
Creates directories.
mkdir script_test && cd script_test
Creates directories.
sudo mkdir /opt/project
Creates directories.
mkdir ~/permission_lab
Creates directories.
mkdir private shared public
Creates directories.
sudo mkdir /opt/shared_project
Creates directories.
mkdir ~/temp_shared
Creates directories.
mkdir -p ~/find_lab/{docs,images,scripts,logs}
Creates directories.
mkdir test_umask_dir
Creates directories.
sudo mkdir -p /opt/shared_project
Creates directories.
mkdir test_subdir
Creates directories.
mkdir special_examples
Creates directories.
mkdir -p "$PROJECT_DIR"
Creates directories.
mkdir -p "$PROJECT_DIR"/{src,docs,config,logs}
Creates directories.
mkdir -p "$BACKUP_DIR"
Creates directories.

=== mkhomedir_helper ===
sudo mkhomedir_helper username
Creates and initializes a user home directory.

=== more ===
more filename.txt
Views text one screen at a time.
More content
Views text one screen at a time.

=== mount ===
mount | grep $(df . | tail -1 | awk '{print $1}')
Attaches a filesystem to the directory tree.

=== mv ===
mv oldname.txt newname.txt
Moves or renames files and directories.
mv report.txt final-report.txt
Moves or renames files and directories.
mv file.txt /path/to/destination/
Moves or renames files and directories.
mv document.txt ~/Documents/
Moves or renames files and directories.
mv report.txt ../archive/
Moves or renames files and directories.
mv notes.txt ../
Moves or renames files and directories.

=== mysql ===
mysql -u root -p database_name < backup.sql
Connects to or runs queries against a MySQL server.

=== mysqldump ===
mysqldump -u root -p database_name > backup.sql
Exports a MySQL database as SQL statements.
mysqldump -u root -p --all-databases > all_databases.sql
Exports a MySQL database as SQL statements.

=== nano ===
nano filename.txt
Edits a text file in the terminal.
nano ~/.bashrc
Edits a text file in the terminal.
nano hello-world.sh
Edits a text file in the terminal.
sudo nano /etc/systemd/system/myapp.service
Edits a text file in the terminal.
sudo nano /etc/cron.daily/backup
Edits a text file in the terminal.

=== nc ===
NC='\033[0m'
Reads or writes data over a network connection.

=== netstat ===
netstat -tuln
Displays network connections and routing information.

=== nice ===
nice -n 10 command
Runs a command with a selected scheduling priority.
nice -n -5 command
Runs a command with a selected scheduling priority.

=== nmcli ===
nmcli device status
Controls NetworkManager from the command line.

=== node ===
node app.js
Runs JavaScript with Node.js.

=== nohup ===
nohup command &
Runs a command immune to hangup signals.

=== nslookup ===
nslookup google.com
Queries DNS servers for name or address records.

=== passwd ===
my_shell=$(grep "^$USER:" /etc/passwd | cut -d: -f7)
Changes a user password.
sudo passwd newuser
Changes a user password.
passwd
Changes a user password.
sudo passwd username
Changes a user password.
sudo passwd -l username
Changes a user password.
sudo passwd -u username
Changes a user password.
sudo passwd -S username
Changes a user password.
sudo passwd -e username
Changes a user password.
sudo passwd alice
Changes a user password.
sudo passwd bob
Changes a user password.
sudo passwd charlie
Changes a user password.
grep -E "(alice|bob|charlie)" /etc/passwd
Changes a user password.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd
Changes a user password.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd | wc -l
Changes a user password.
sudo passwd -S alice bob charlie
Changes a user password.

=== pgrep ===
pgrep firefox
Finds processes by name or attributes.
pgrep -l ssh
Finds processes by name or attributes.

=== ping ===
ping -c1 google.com || echo "No internet connection"
Tests reachability to a network host.
ping google.com
Tests reachability to a network host.
ping -c 4 google.com
Tests reachability to a network host.

=== pkill ===
pkill firefox
Sends a signal to processes selected by name.
sudo pkill -u username
Sends a signal to processes selected by name.

=== printenv ===
printenv | head -20
Displays environment-variable values.

=== printf ===
grep -v "^Name" employees.csv | cut -d, -f3 | \
awk '{sum+=$1; count++} END {printf "%.2f\n", sum/count}'
Prints formatted text.
ps aux | awk 'NR>1 {mem+=$4; count++} END {printf "Average memory usage: %.2f%%\n", mem/count}'
Prints formatted text.

=== ps ===
ps aux > processes.txt
Displays process information.
ps aux | wc -l
Displays process information.
ps aux | sort -k4 -nr | head -5
Displays process information.
ps aux | sort -k4 -nr | head -5 | tr -s ' ' | cut -d' ' -f4,11
Displays process information.
ps aux | head -n 1
Displays process information.
ps aux | grep -v "^USER" | sort -k4 -nr | head -5
Displays process information.
ps aux |
ps aux --sort=-%mem | head -6
Displays process information.
ps aux --sort=-%cpu | head -6
Displays process information.
ps aux | \
grep -v "^USER" | \
awk '{print $4, $11}' | \
sort -nr | \
head -10
Displays process information.
ps aux | awk 'NR>1 {mem+=$4; count++} END {printf "Average memory usage: %.2f%%\n", mem/count}'
Displays process information.
ps aux | awk 'NR>1 {users[$1]++} END {for(user in users) printf "%s: %d processes\n", user, users[user]}'
Displays process information.
ps aux
Displays process information.
ps -ef
Displays process information.
ps aux --forest
Displays process information.
ps -u username
Displays process information.
ps aux | grep username
Displays process information.
ps aux --sort=-%cpu | head -10
Displays process information.
ps aux --sort=-%mem | head -10
Displays process information.
ps aux | grep bash | wc -l
Displays process information.
ps -e --no-headers | wc -l
Displays process information.

=== pv ===
dd if=/dev/sda bs=4M | pv | dd of=backup.img bs=4M
Shows the progress of data passing through a pipe.

=== pwd ===
pwd
Prints the current working directory.
pwd; ls; date
Prints the current working directory.
cd /tmp; ls; pwd
Prints the current working directory.
pwd; date; whoami
Prints the current working directory.
cd /tmp && pwd || echo "Could not change directory"
Prints the current working directory.
cd /tmp && pwd && cd ~ && pwd
Prints the current working directory.

=== python3 ===
command -v python3 && echo "Python 3 available"
Runs Python 3 programs or an interactive interpreter.
command -v python3
Runs Python 3 programs or an interactive interpreter.

=== read ===
read name
Reads input into shell variables.
read -p "Enter your age: " age
Reads input into shell variables.
read -p "Enter your name: " name
Reads input into shell variables.
read -p "Enter 'quit' to exit: " input
Reads input into shell variables.
while read -r line; do
Reads input into shell variables.
read -p "Enter your choice (1-3): " choice
Reads input into shell variables.
read -p "Enter a file extension: " ext
Reads input into shell variables.
read -p "Enter name: " name
Reads input into shell variables.
read -p "Name: " naam
Reads input into shell variables.
read -p "Time slot (e.g. 14:00-16:00): " tijdslot
Reads input into shell variables.
read -p "Date (YYYY-MM-DD): " datum
Reads input into shell variables.
read -p "How many recent entries to show? " aantal
Reads input into shell variables.

=== readlink ===
readlink softlink.txt
Displays or resolves a symbolic-link target.
readlink ../test_link
Displays or resolves a symbolic-link target.

=== renice ===
renice 5 PID
Changes the scheduling priority of a running process.
renice -5 -u username
Changes the scheduling priority of a running process.

=== rm ===
rm filename.txt
Removes files or directories.
rm -i filename.txt
Removes files or directories.
rm -r directory_with_contents
Removes files or directories.
rm -rf directory
Removes files or directories.
rm nonexistent.txt 2>/dev/null || echo "File didn't exist"
Removes files or directories.
cd ~ && rm -rf /tmp/lab5 /tmp/lab5_existing
Removes files or directories.
rm *.tmp *~ *.bak
Removes files or directories.
rm hardlink.txt
Removes files or directories.
rm softlink.txt
Removes files or directories.
rm original.txt
Removes files or directories.
rm -rf globbing_test
Removes files or directories.
cd .. && rm -rf temp_test
Removes files or directories.
cd .. && rm -rf temp_archive
Removes files or directories.
cd .. && rm -rf temp_links
Removes files or directories.
rm test.dat
Removes files or directories.
rm ~/users.txt ~/groups.txt
Removes files or directories.
sudo rm -f /etc/sudoers.d/charlie
Removes files or directories.
sudo rm -f /etc/sudoers.d/developers
Removes files or directories.
sudo rm -f /etc/sudoers.d/alice-nginx
Removes files or directories.
rm -rf special_examples
Removes files or directories.
rm -f test_umask_*
Removes files or directories.
rm -f acl_test.txt
Removes files or directories.
rm -f xattr_test.txt
Removes files or directories.
rm -f selinux_test.txt
Removes files or directories.

=== rmdir ===
rmdir empty_directory
Removes empty directories.

=== route ===
route -n
Displays or changes IP routing information.

=== rpm ===
rpm -qa
Installs, queries, or removes RPM packages.

=== rsync ===
rsync -av --delete /home/ /backup/home/
Synchronizes files and directories locally or remotely.
rsync -av /home/ user@backup-server:/backups/home/
Synchronizes files and directories locally or remotely.

=== sar ===
sar 1 10
Collects or reports system activity statistics.
sar -u 1 10
Collects or reports system activity statistics.

=== script.sh ===
./script.sh
Runs the script.sh shell-script example.

=== sed ===
sed 's/cat/dog/g'
Edits or transforms text streams using commands.
sed 's/old/new/' file.txt
Edits or transforms text streams using commands.
sed 's/old/new/g' file.txt
Edits or transforms text streams using commands.
sed 's/old/new/2' file.txt
Edits or transforms text streams using commands.
sed 's/old/new/gi' file.txt
Edits or transforms text streams using commands.
sed '/pattern/d' file.txt
Edits or transforms text streams using commands.
sed '1d' file.txt
Edits or transforms text streams using commands.
sed '$d' file.txt
Edits or transforms text streams using commands.
sed '1,5d' file.txt
Edits or transforms text streams using commands.
sed -n '1,5p' file.txt
Edits or transforms text streams using commands.
sed -n '/pattern/p' file.txt
Edits or transforms text streams using commands.
sed -i 's/old/new/g' file.txt
Edits or transforms text streams using commands.
sed -i.bak 's/old/new/g' file.txt
Edits or transforms text streams using commands.
sed -e 's/old1/new1/g' -e 's/old2/new2/g' file.txt
Edits or transforms text streams using commands.
sed 's|/old/path|/new/path|g' file.txt
Edits or transforms text streams using commands.
sed '1i\New first line' file.txt
Edits or transforms text streams using commands.
sed '$a\New last line' file.txt
Edits or transforms text streams using commands.
echo "User: john@example.com" | sed 's/User: \([^@]*\)@.*/Username: \1/'
Edits or transforms text streams using commands.
sed 's/User: \([^@]*\)@.*/Username: \1/' mixed_data.txt |
sed -n 's/.*ID: \([0-9]\+\).*/\1/p' mixed_data.txt | sort -n
Edits or transforms text streams using commands.
sed 's/User: \([^@]*\)@.*/Username: \1/' mixed_data.txt | \
grep "Username:"
Edits or transforms text streams using commands.
sed 's/\(User\|Admin\|Guest\): \([^@]*\)@\([^[:space:]]*\).*/Role: \1, Name: \2, Domain: \3/' mixed_data.txt
Edits or transforms text streams using commands.
sed 's/^\([^:]*\):.*/\1/' mixed_data.txt | sort | uniq -c
Edits or transforms text streams using commands.
echo "Hello World" | sed 's/\(.*\) \(.*\)/\2, \1/'
Edits or transforms text streams using commands.
echo "line1\nline2\nline3" | sed '2d'
Edits or transforms text streams using commands.
echo "apple,banana,cherry" | sed 's/,/\n/g'
Edits or transforms text streams using commands.
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'
Edits or transforms text streams using commands.
find /boot -type f 2>/dev/null | sed 's/.*\.//' | sort | uniq -c | sort -nr
Edits or transforms text streams using commands.

=== service ===
[Service]
Tests the stated condition and runs the following command when the condition is satisfied.
for service in "${services[@]}"; do
Controls a system service.

=== set ===
set
Displays or changes shell options and positional parameters.
set | grep VAR_NAME
Displays or changes shell options and positional parameters.

=== setfacl ===
if command -v setfacl >/dev/null 2>&1; then
Sets file access-control lists.
setfacl -m u:alice:rw acl_test.txt 2>/dev/null || echo "ACL not supported or user alice doesn't exist"
Sets file access-control lists.

=== sh ===
for ext in txt pdf jpg sh; do
Runs commands or shell scripts with a POSIX-style shell.
sh files: 1
Runs commands or shell scripts with a POSIX-style shell.
grep "/bin/bash\|/bin/sh" /etc/passwd
Runs commands or shell scripts with a POSIX-style shell.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd
Runs commands or shell scripts with a POSIX-style shell.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd | wc -l
Runs commands or shell scripts with a POSIX-style shell.

=== shell syntax ===
MY_VARIABLE="Hello World"
Shows shell assignments, expansions, conditionals, loops, and operators.
NAME="Linux Student"
Shows shell assignments, expansions, conditionals, loops, and operators.
NUMBER=42
Shows shell assignments, expansions, conditionals, loops, and operators.
MY_VAR="test"
Shows shell assignments, expansions, conditionals, loops, and operators.
source ~/.bashrc
Shows shell assignments, expansions, conditionals, loops, and operators.
. ~/.bashrc
Shows shell assignments, expansions, conditionals, loops, and operators.
MY_NAME="Your Name"
Shows shell assignments, expansions, conditionals, loops, and operators.
MY_COURSE="Linux Introduction"
Shows shell assignments, expansions, conditionals, loops, and operators.
LOCAL_VAR="Only here"
Shows shell assignments, expansions, conditionals, loops, and operators.
VAR="Hello World"
Shows shell assignments, expansions, conditionals, loops, and operators.
MY_TEMP="Temporary"
Shows shell assignments, expansions, conditionals, loops, and operators.
WRONG=Hello World
Shows shell assignments, expansions, conditionals, loops, and operators.
CORRECT="Hello World"
Shows shell assignments, expansions, conditionals, loops, and operators.
NAME="Linux"
Shows shell assignments, expansions, conditionals, loops, and operators.
MESSAGE="Hello"
Shows shell assignments, expansions, conditionals, loops, and operators.
PRICE="\$10"
Shows shell assignments, expansions, conditionals, loops, and operators.
PATH_WIN="C:\\Users\\Admin"
Shows shell assignments, expansions, conditionals, loops, and operators.
QUOTE='"Hello World"'
Shows shell assignments, expansions, conditionals, loops, and operators.
RED='\033[31m'
Shows shell assignments, expansions, conditionals, loops, and operators.
GREEN='\033[32m'
Shows shell assignments, expansions, conditionals, loops, and operators.
RESET='\033[0m'
Shows shell assignments, expansions, conditionals, loops, and operators.
fi
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ $? -eq 0 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
else
Shows shell assignments, expansions, conditionals, loops, and operators.
COURSE="Introduction to Linux"
Shows shell assignments, expansions, conditionals, loops, and operators.
for i in {1..3}; do
Shows shell assignments, expansions, conditionals, loops, and operators.
done
Shows shell assignments, expansions, conditionals, loops, and operators.
{
Shows shell assignments, expansions, conditionals, loops, and operators.
}
PID=$!
Shows shell assignments, expansions, conditionals, loops, and operators.
NAME="Test User"
Shows shell assignments, expansions, conditionals, loops, and operators.
name="Linux User"
Shows shell assignments, expansions, conditionals, loops, and operators.
age=25
Shows shell assignments, expansions, conditionals, loops, and operators.
name="Alice"
Shows shell assignments, expansions, conditionals, loops, and operators.
today=$(date +%F)
Shows shell assignments, expansions, conditionals, loops, and operators.
a=5
Shows shell assignments, expansions, conditionals, loops, and operators.
b=3
Shows shell assignments, expansions, conditionals, loops, and operators.
counter=1
Shows shell assignments, expansions, conditionals, loops, and operators.
counter=$((counter + 1))
Shows shell assignments, expansions, conditionals, loops, and operators.
username=${1:-guest}
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ $# -lt 2 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
source_file="$1"
Shows shell assignments, expansions, conditionals, loops, and operators.
destination="$2"
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$age" -ge 18 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [ "$age" -ge 13 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d "$HOME/backup" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -z "$name" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [ "$name" = "admin" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ $# -lt 1 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$age" -ge 18 ] && [ "$age" -le 65 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$name" = "admin" ] || [ "$name" = "root" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ ! -d "$HOME/backup" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ ! -f "$1" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
for fruit in apple orange banana; do
Shows shell assignments, expansions, conditionals, loops, and operators.
for i in {1..5}; do
Shows shell assignments, expansions, conditionals, loops, and operators.
while [ $counter -le 5 ]; do
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$input" = "quit" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
for i in {0..20..2}; do
Shows shell assignments, expansions, conditionals, loops, and operators.
for ((i=1; i<=5; i++)); do
Shows shell assignments, expansions, conditionals, loops, and operators.
case $choice in
Shows shell assignments, expansions, conditionals, loops, and operators.
case $ext in
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ $# -ne 1 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
folder="$1"
Shows shell assignments, expansions, conditionals, loops, and operators.
backup_dir="$HOME/backups"
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ ! -d "$folder" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
backup_file="$backup_dir/$(basename "$folder")-$today.tar.gz"
Shows shell assignments, expansions, conditionals, loops, and operators.
name="John"
Shows shell assignments, expansions, conditionals, loops, and operators.
current_date=$(date)
Shows shell assignments, expansions, conditionals, loops, and operators.
current_date=`date`
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -x greeting.sh ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -x count_files.sh ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -x file_checker.sh ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -x system_monitor.sh ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
for user in alice bob charlie; do
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$group_count" -gt 2 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
for home in /home/*; do
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d "$home/.ssh" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
user=$(basename "$home")
Shows shell assignments, expansions, conditionals, loops, and operators.
for group in developers testers project-alpha; do
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -f /etc/ssh/sshd_config ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d ~/permission_lab ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d ~/find_lab ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d /opt/shared_project ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -f security_report.txt ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
[Unit]
Tests the stated condition and runs the following command when the condition is satisfied.
Description=My Application
Shows shell assignments, expansions, conditionals, loops, and operators.
After=network.target
Shows shell assignments, expansions, conditionals, loops, and operators.
User=myuser
Shows shell assignments, expansions, conditionals, loops, and operators.
WorkingDirectory=/opt/myapp
Shows shell assignments, expansions, conditionals, loops, and operators.
ExecStart=/opt/myapp/start.sh
Shows shell assignments, expansions, conditionals, loops, and operators.
ExecReload=/bin/kill -HUP $MAINPID
Shows shell assignments, expansions, conditionals, loops, and operators.
Restart=always
Shows shell assignments, expansions, conditionals, loops, and operators.
[Install]
Tests the stated condition and runs the following command when the condition is satisfied.
WantedBy=multi-user.target
Shows shell assignments, expansions, conditionals, loops, and operators.
BACKUP_DIR="/backups"
Shows shell assignments, expansions, conditionals, loops, and operators.
SOURCE_DIRS="/home /etc /opt"
Shows shell assignments, expansions, conditionals, loops, and operators.
for dir in $SOURCE_DIRS; do
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -d "$dir" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
RED='\033[0;31m'
Shows shell assignments, expansions, conditionals, loops, and operators.
GREEN='\033[0;32m'
Shows shell assignments, expansions, conditionals, loops, and operators.
YELLOW='\033[1;33m'
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ "$EUID" -ne 0 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
PROJECT_DIR="/opt/shared_project"
Shows shell assignments, expansions, conditionals, loops, and operators.
REPORT_FILE="/tmp/system-setup-report.txt"
Shows shell assignments, expansions, conditionals, loops, and operators.
services=("ssh" "nginx" "cron")
Shows shell assignments, expansions, conditionals, loops, and operators.
LOG_FILE="/var/log/maintenance.log"
Shows shell assignments, expansions, conditionals, loops, and operators.
BACKUP_DIR="/maintenance_backups"
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -s /tmp/world_writable_files.txt ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ -z "$username" ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [ $# -eq 0 ]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
case $opt in
Shows shell assignments, expansions, conditionals, loops, and operators.
DEBUG=true
Shows shell assignments, expansions, conditionals, loops, and operators.
case "$OPTARG" in
Shows shell assignments, expansions, conditionals, loops, and operators.
if [[ condition ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [[ condition ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [[ $# -eq 0 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [[ "$1" == "-v" ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
case "$variable" in
Shows shell assignments, expansions, conditionals, loops, and operators.
case "$1" in
Shows shell assignments, expansions, conditionals, loops, and operators.
if [[ $# -gt 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [[ $# -eq 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [[ $# -gt 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
if [[ $# -ne 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
LOGFILE="/home/$USER/studylog.txt"
Shows shell assignments, expansions, conditionals, loops, and operators.
timestamp=$(date "+%Y-%m-%d %H:%M")
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [[ "$1" == "-l" && $# -eq 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.
elif [[ "$1" == "-d" && $# -eq 1 ]]; then
Shows shell assignments, expansions, conditionals, loops, and operators.

=== shopt ===
shopt -s extglob
Displays or changes Bash shell options.
shopt -s globstar
Displays or changes Bash shell options.

=== sleep ===
sleep 30 &
Pauses execution for a specified time.
sleep 10 &
Pauses execution for a specified time.
sleep 5 &
Pauses execution for a specified time.
echo "Starting"; sleep 2; echo "Done"
Pauses execution for a specified time.
sleep 15 &
Pauses execution for a specified time.
sleep $((i*2)) &
Pauses execution for a specified time.
sleep 5
Pauses execution for a specified time.
sleep 10&
Pauses execution for a specified time.
sleep 3 &
Pauses execution for a specified time.
sleep 1
Pauses execution for a specified time.
sleep 2m
Pauses execution for a specified time.

=== sort ===
sort < unsorted.txt
Sorts lines of text.
cat file.txt | \
grep "pattern" | \
sort | \
uniq -c | \
sort -nr
Sorts lines of text.
tree project/ || find project/ -type f | sort
Sorts lines of text.
tree restore_test/ || find restore_test/ -type f | sort
Sorts lines of text.
cat /etc/passwd | grep bash | cut -d: -f1 | sort
Sorts lines of text.
sort file.txt
Sorts lines of text.
sort -r file.txt
Sorts lines of text.
sort -n numbers.txt
Sorts lines of text.
sort -nr numbers.txt
Sorts lines of text.
sort -u file.txt
Sorts lines of text.
sort -f names.txt
Sorts lines of text.
sort -t: -k3 -n /etc/passwd
Sorts lines of text.
sort -t, -k2 data.csv
Sorts lines of text.
sort -k2 file.txt
Sorts lines of text.
du -sh * | sort -h
Sorts lines of text.
du -sh * | sort -hr | head -5
Sorts lines of text.
ls -l | sort -k5 -nr | head -5
Sorts lines of text.
ps aux | sort -k4 -nr | head -5
Sorts lines of text.
sort logfile.txt
Sorts lines of text.
sort fruit.txt | uniq -c | sort -nr
Sorts lines of text.
sort file.txt | uniq
Sorts lines of text.
sort file.txt | uniq -c
Sorts lines of text.
sort file.txt | uniq -d
Sorts lines of text.
sort file.txt | uniq -u
Sorts lines of text.
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -nr
Sorts lines of text.
cut -d: -f7 /etc/passwd | sort | uniq | wc -l
Sorts lines of text.
cut -d: -f4 /etc/passwd | sort | uniq -d
Sorts lines of text.
grep "ERROR" log.txt | cut -d' ' -f4 | sort | uniq -c
Sorts lines of text.
sort file1.txt > sorted1.txt
Sorts lines of text.
sort file2.txt > sorted2.txt
Sorts lines of text.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c | sort -nr | head -3
Sorts lines of text.
grep "404" access.log | cut -d' ' -f1 | sort
Sorts lines of text.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c
Sorts lines of text.
sort |
sort -nr |
Sorts lines of text.
grep "/bin/bash$" /etc/passwd | cut -d: -f1 | sort
Sorts lines of text.
ps aux | sort -k4 -nr | head -5 | tr -s ' ' | cut -d' ' -f4,11
Sorts lines of text.
sort -nr
Sorts lines of text.
sort -n |
sort -n
Sorts lines of text.
ps aux | grep -v "^USER" | sort -k4 -nr | head -5
Sorts lines of text.
who | cut -d' ' -f1 | sort | uniq -c
Sorts lines of text.
sort -k5 -nr |
cut -d: -f1 /etc/passwd | sort -r
Sorts lines of text.
sort -t: -k3 -n /etc/passwd | cut -d: -f1,3 | head -5
Sorts lines of text.
cut -d: -f7 /etc/passwd | sort -u | wc -l
Sorts lines of text.
cut -d: -f1 /etc/passwd | sort > ~/users.txt
Sorts lines of text.
grep -v "^Name" employees.csv | \
cut -d, -f2 | \
sort | \
uniq -c | \
sort -nr
Sorts lines of text.
grep -v "^Name" employees.csv | awk -F, '{print $2}' | sort | uniq -c | sort -nr
Sorts lines of text.
grep -v "^Name" employees.csv | \
cut -d, -f3 | \
sort -n | \
tail -3
Sorts lines of text.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | head -1
Sorts lines of text.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | tail -1
Sorts lines of text.
grep -o '@[a-zA-Z0-9.-]\+\.[a-zA-Z]\{2,\}' mixed_data.txt | sort | uniq -c
Sorts lines of text.
grep -o 'ID: [0-9]\+' mixed_data.txt | \
cut -d' ' -f2 | \
sort -n
Sorts lines of text.
sed -n 's/.*ID: \([0-9]\+\).*/\1/p' mixed_data.txt | sort -n
Sorts lines of text.
awk '{match($0, /ID: ([0-9]+)/, arr); if(arr[1]) print arr[1]}' mixed_data.txt | sort -n
Sorts lines of text.
sed 's/^\([^:]*\):.*/\1/' mixed_data.txt | sort | uniq -c
Sorts lines of text.
ps aux | \
grep -v "^USER" | \
awk '{print $4, $11}' | \
sort -nr | \
head -10
Sorts lines of text.
who | awk '{print $1}' | sort | uniq | wc -l
Sorts lines of text.
df -h | grep -v "^Filesystem" | \
sort -k5 -nr | \
head -5
Sorts lines of text.
du -sh /* 2>/dev/null | sort -hr | head -10
Sorts lines of text.
awk '{print $1}' access.log | sort | uniq -c | sort -nr
Sorts lines of text.
awk '{print $6}' access.log | tr -d '"' | sort | uniq -c
Sorts lines of text.
echo -e "10\n2\n1" | sort
Sorts lines of text.
echo -e "10\n2\n1" | sort -n
Sorts lines of text.
echo -e "3\n1\n2" | sort -n
Sorts lines of text.
echo -e "apple\nbanana\napple" | sort | uniq -c | sort -nr
Sorts lines of text.
cut -d: -f1 /etc/group | sort
Sorts lines of text.
tree ~/find_lab 2>/dev/null || find ~/find_lab -type f | sort
Sorts lines of text.
find . -type f -exec stat -c "%s %n" {} \; | sort -n
Sorts lines of text.
du -sh /* | sort -hr
Sorts lines of text.
ls -la /etc | sort -k5 -n
Sorts lines of text.
cat /etc/passwd | sort
Sorts lines of text.
ls -la /usr/share | tee listing.txt | sort -k5 -n
Sorts lines of text.
sort -n file.txt
Sorts lines of text.
sort -nr file.txt
Sorts lines of text.
sort -t':' -k3 -n file.txt
Sorts lines of text.
sort file.txt | uniq -c | sort -nr
Sorts lines of text.
ls -l /tmp | sort -k5 -n
Sorts lines of text.
ls -l /tmp | sort -k5 -rn
Sorts lines of text.
ls -la /usr/share | tee details.txt | sort -k5 -n
Sorts lines of text.
sort words.txt | uniq -c | sort -nr
Sorts lines of text.
find /boot -type f 2>/dev/null | sed 's/.*\.//' | sort | uniq -c | sort -nr
Sorts lines of text.
ls -l /var/log | sort -k5 -rn
Sorts lines of text.

=== ss ===
ss -tuln
Displays socket and network-connection information.
ss -tup
Displays socket and network-connection information.
ss -tuln | wc -l
Displays socket and network-connection information.

=== stat ===
stat filename.txt
Displays file or filesystem metadata.
stat original.txt
Displays file or filesystem metadata.
stat file.txt
Displays file or filesystem metadata.
stat hardlink.txt
Displays file or filesystem metadata.
stat softlink.txt
Displays file or filesystem metadata.
stat original.txt hardlink.txt | grep Size
Displays file or filesystem metadata.
stat -c%s *.file
Displays file or filesystem metadata.
stat -c "%a %n" private/ private/secret.txt
Displays file or filesystem metadata.
stat -c "%a %n" shared/ shared/team.txt
Displays file or filesystem metadata.
stat -c "%a %n" public/ public/readme.txt
Displays file or filesystem metadata.
stat -c "%a %n" /opt/shared_project
Displays file or filesystem metadata.
stat -c "File: %n, Group: %G" test_file.txt
Displays file or filesystem metadata.
stat -c "%a %n" ~/temp_shared
Displays file or filesystem metadata.

=== su ===
su - alice
Switches to another user account.
su -
Switches to another user account.
sudo su
Switches to another user account.
sudo su -
Switches to another user account.
su - $USER
Switches to another user account.

=== sudo ===
sudo su
Runs a command with elevated privileges.
sudo apt update
Runs a command with elevated privileges.
sudo -u postgres psql
Runs a command with elevated privileges.
sudo -i
Runs a command with elevated privileges.
sudo -s
Runs a command with elevated privileges.
alias update='sudo apt update && sudo apt upgrade'
Runs a command with elevated privileges.
sudo apt update && sudo apt install nginx && sudo systemctl start nginx
Runs a command with elevated privileges.
sudo cat /etc/shadow
Runs a command with elevated privileges.
sudo : x : 27 : john,alice
Runs a command with elevated privileges.
sudo adduser newuser
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash newuser
Runs a command with elevated privileges.
sudo passwd newuser
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash -c "Alice Johnson" alice
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash -G sudo,developers newuser
Runs a command with elevated privileges.
sudo passwd username
Runs a command with elevated privileges.
sudo passwd -l username
Runs a command with elevated privileges.
sudo passwd -u username
Runs a command with elevated privileges.
sudo passwd -S username
Runs a command with elevated privileges.
sudo passwd -e username
Runs a command with elevated privileges.
sudo usermod -aG developers username
Runs a command with elevated privileges.
sudo usermod -c "New Name" username
Runs a command with elevated privileges.
sudo usermod -s /bin/zsh username
Runs a command with elevated privileges.
sudo usermod -L username
Runs a command with elevated privileges.
sudo usermod -U username
Runs a command with elevated privileges.
sudo usermod -l newname oldname
Runs a command with elevated privileges.
sudo usermod -d /new/home -m username
Runs a command with elevated privileges.
sudo usermod -g newgroup username
Runs a command with elevated privileges.
sudo usermod -e 2027-06-30 username
Runs a command with elevated privileges.
sudo userdel username
Runs a command with elevated privileges.
sudo userdel -r username
Runs a command with elevated privileges.
sudo groupadd developers
Runs a command with elevated privileges.
sudo usermod -aG developers alice
Runs a command with elevated privileges.
sudo usermod -aG developers bob
Runs a command with elevated privileges.
sudo usermod -aG developers student
Runs a command with elevated privileges.
sudo usermod -aG developers "$user"
Runs a command with elevated privileges.
sudo groupadd -g 2000 projectx
Runs a command with elevated privileges.
sudo groupadd -r servicegroup
Runs a command with elevated privileges.
sudo groupmod -n newname oldname
Runs a command with elevated privileges.
sudo groupmod -g 2500 groupname
Runs a command with elevated privileges.
sudo gpasswd -A alice developers
Runs a command with elevated privileges.
sudo delgroup groupname
Runs a command with elevated privileges.
sudo command
Runs a command with elevated privileges.
sudo -u alice command
Runs a command with elevated privileges.
sudo !!
Runs a command with elevated privileges.
sudo -l
Runs a command with elevated privileges.
sudo su -
Runs a command with elevated privileges.
sudo usermod -aG sudo alice
Runs a command with elevated privileges.
sudo visudo
Runs a command with elevated privileges.
sudo visudo -f /etc/sudoers.d/charlie
Runs a command with elevated privileges.
sudo visudo -c
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash alice
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash bob
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash charlie
Runs a command with elevated privileges.
sudo passwd alice
Runs a command with elevated privileges.
sudo passwd bob
Runs a command with elevated privileges.
sudo passwd charlie
Runs a command with elevated privileges.
sudo usermod -c "Alice Johnson" alice
Runs a command with elevated privileges.
sudo usermod -aG sudo bob
Runs a command with elevated privileges.
sudo groupadd testers
Runs a command with elevated privileges.
sudo groupadd project-alpha
Runs a command with elevated privileges.
sudo usermod -aG testers charlie
Runs a command with elevated privileges.
sudo usermod -aG project-alpha alice
Runs a command with elevated privileges.
sudo usermod -aG project-alpha charlie
Runs a command with elevated privileges.
sudo whoami
Runs a command with elevated privileges.
sudo -u charlie sudo systemctl status ssh
Runs a command with elevated privileges.
sudo cut -d: -f1,2 /etc/shadow | grep ":$"
Runs a command with elevated privileges.
sudo grep "Failed password" /var/log/auth.log | tail -10
Runs a command with elevated privileges.
sudo usermod -L -s /usr/sbin/nologin username
Runs a command with elevated privileges.
sudo usermod -U -s /bin/bash username
Runs a command with elevated privileges.
sudo chage -l username
Runs a command with elevated privileges.
sudo chage -M 90 -m 7 -W 7 username
Runs a command with elevated privileges.
sudo chage -d 0 username
Runs a command with elevated privileges.
sudo chage -E 2027-06-30 username
Runs a command with elevated privileges.
sudo apt install libpam-pwquality
Runs a command with elevated privileges.
sudo faillock --user username
Runs a command with elevated privileges.
sudo faillock --user username --reset
Runs a command with elevated privileges.
sudo chmod 750 /home/username
Runs a command with elevated privileges.
sudo -l -U username
Runs a command with elevated privileges.
echo "alice:alice123" | sudo chpasswd
Runs a command with elevated privileges.
echo "bob:bob123" | sudo chpasswd
Runs a command with elevated privileges.
echo "charlie:charlie123" | sudo chpasswd
Runs a command with elevated privileges.
sudo cat /etc/shadow | grep alice
Runs a command with elevated privileges.
sudo usermod -s /bin/zsh charlie
Runs a command with elevated privileges.
sudo usermod -e 2024-12-31 alice
Runs a command with elevated privileges.
sudo -u bob sudo whoami
Runs a command with elevated privileges.
sudo chage -l alice
Runs a command with elevated privileges.
sudo gpasswd -M alice,bob developers
Runs a command with elevated privileges.
sudo -V | head -5
Runs a command with elevated privileges.
sudo -u alice sudo whoami
Runs a command with elevated privileges.
sudo -u alice sudo -l
Runs a command with elevated privileges.
sudo bash -c 'echo "charlie ALL=(ALL) NOPASSWD: /usr/bin/systemctl status *" >> /etc/sudoers.d/charlie'
Adds a sudoers rule granting charlie passwordless access to the specified systemctl status command.
sudo cat /etc/sudoers.d/charlie
Runs a command with elevated privileges.
sudo bash -c 'echo "%developers ALL=(ALL) /usr/bin/apt update, /usr/bin/apt upgrade" >> /etc/sudoers.d/developers'
Adds a sudoers rule allowing developers to run the listed apt update and upgrade commands.
sudo bash -c 'echo "alice ALL=(ALL) NOPASSWD: /bin/systemctl restart nginx" >> /etc/sudoers.d/alice-nginx'
Adds a sudoers rule granting alice passwordless access to restart nginx; this grants elevated privileges.
sudo tail -10 /var/log/auth.log | grep sudo
Runs a command with elevated privileges.
sudo rm -f /etc/sudoers.d/charlie
Runs a command with elevated privileges.
sudo rm -f /etc/sudoers.d/developers
Runs a command with elevated privileges.
sudo rm -f /etc/sudoers.d/alice-nginx
Runs a command with elevated privileges.
sudo awk -F: '$2 == "" {print $1}' /etc/shadow
Runs a command with elevated privileges.
sudo awk -F: '$2 == "*" || $2 == "!" {print $1}' /etc/shadow
Runs a command with elevated privileges.
sudo passwd -S alice bob charlie
Runs a command with elevated privileges.
sudo grep "sudo:" /var/log/auth.log | tail -5
Runs a command with elevated privileges.
sudo grep "sshd.*Accepted" /var/log/auth.log | tail -5
Runs a command with elevated privileges.
sudo usermod -aG sudo username
Runs a command with elevated privileges.
sudo mkhomedir_helper username
Runs a command with elevated privileges.
sudo userdel username && sudo useradd -m username
Runs a command with elevated privileges.
sudo chown alice file.txt
Runs a command with elevated privileges.
sudo chown alice:developers file.txt
Runs a command with elevated privileges.
sudo chown :developers file.txt
Runs a command with elevated privileges.
sudo chown alice: file.txt
Runs a command with elevated privileges.
sudo chown -R alice:alice /home/alice
Runs a command with elevated privileges.
sudo chgrp -R developers project/
Runs a command with elevated privileges.
sudo chown -R www-data:www-data /var/www/html/
Runs a command with elevated privileges.
sudo chown -R alice:alice /home/alice/
Runs a command with elevated privileges.
sudo chown -R :developers /opt/project/
Runs a command with elevated privileges.
sudo chmod -R g+w /opt/project/
Runs a command with elevated privileges.
sudo mkdir /opt/project
Runs a command with elevated privileges.
sudo chgrp developers /opt/project
Runs a command with elevated privileges.
sudo chmod 2775 /opt/project
Runs a command with elevated privileges.
sudo apt install plocate
Runs a command with elevated privileges.
sudo updatedb
Runs a command with elevated privileges.
sudo timedatectl set-time "2024-01-15 14:30:00"
Runs a command with elevated privileges.
sudo apt install ncal
Runs a command with elevated privileges.
sudo useradd -m -s /bin/bash testuser
Runs a command with elevated privileges.
sudo -u testuser ls /tmp/permission_lab/private
Runs a command with elevated privileges.
sudo usermod -aG developers $USER
Runs a command with elevated privileges.
sudo mkdir /opt/shared_project
Runs a command with elevated privileges.
sudo chgrp developers /opt/shared_project
Runs a command with elevated privileges.
sudo chmod 2775 /opt/shared_project
Runs a command with elevated privileges.
sudo find /usr -perm -4000 -type f 2>/dev/null | head -10
Runs a command with elevated privileges.
sudo find /home -nouser 2>/dev/null
Runs a command with elevated privileges.
if sudo useradd -m testuser 2>/dev/null; then
Runs a command with elevated privileges.
sudo -u testuser cat private/secret.txt 2>&1 || echo "Expected: Permission denied for private file"
Runs a command with elevated privileges.
sudo -u testuser cat public/readme.txt 2>&1 && echo "Success: Public file accessible"
Runs a command with elevated privileges.
sudo userdel -r testuser 2>/dev/null
Runs a command with elevated privileges.
sudo mkdir -p /opt/shared_project
Runs a command with elevated privileges.
sudo groupadd developers 2>/dev/null || echo "Developers group already exists"
Runs a command with elevated privileges.
sudo find /usr -perm -2000 -type f 2>/dev/null | head -10
Runs a command with elevated privileges.
sudo find /usr -perm -6000 -type f 2>/dev/null
Runs a command with elevated privileges.
sudo find /home -nouser 2>/dev/null | head -5
Runs a command with elevated privileges.
sudo find /home -nogroup 2>/dev/null | head -5
Runs a command with elevated privileges.
sudo find /etc -type f -mtime -7 2>/dev/null | head -10
Runs a command with elevated privileges.
sudo find /home -name ".*" -type f 2>/dev/null | head -10
Runs a command with elevated privileges.
sudo find /usr -type f -exec getcap {} \; 2>/dev/null | grep -v "=" | head -5
Runs a command with elevated privileges.
sudo pkill -u username
Runs a command with elevated privileges.
sudo systemctl start ssh
Runs a command with elevated privileges.
sudo systemctl stop ssh
Runs a command with elevated privileges.
sudo systemctl restart ssh
Runs a command with elevated privileges.
sudo systemctl reload ssh
Runs a command with elevated privileges.
sudo systemctl enable ssh
Runs a command with elevated privileges.
sudo systemctl disable ssh
Runs a command with elevated privileges.
sudo systemctl enable --now ssh
Runs a command with elevated privileges.
sudo nano /etc/systemd/system/myapp.service
Runs a command with elevated privileges.
sudo systemctl daemon-reload
Runs a command with elevated privileges.
sudo systemctl enable myapp
Runs a command with elevated privileges.
sudo systemctl start myapp
Runs a command with elevated privileges.
sudo systemctl set-default multi-user.target
Runs a command with elevated privileges.
sudo systemctl set-default graphical.target
Runs a command with elevated privileges.
sudo systemctl isolate rescue.target
Runs a command with elevated privileges.
sudo systemctl isolate multi-user.target
Runs a command with elevated privileges.
sudo crontab -e -u username
Runs a command with elevated privileges.
sudo nano /etc/cron.daily/backup
Runs a command with elevated privileges.
sudo chmod +x /etc/cron.daily/backup
Runs a command with elevated privileges.
sudo ip addr add 192.168.1.100/24 dev eth0
Runs a command with elevated privileges.
sudo ip route add default via 192.168.1.1
Runs a command with elevated privileges.
sudo ip link set eth0 up
Runs a command with elevated privileges.
sudo ip link set eth0 down
Runs a command with elevated privileges.
sudo systemctl status ssh
Runs a command with elevated privileges.
sudo ufw status
Runs a command with elevated privileges.
sudo ufw enable
Runs a command with elevated privileges.
sudo ufw allow ssh
Runs a command with elevated privileges.
sudo ufw allow 80/tcp
Runs a command with elevated privileges.
sudo ufw deny 23/tcp
Runs a command with elevated privileges.
sudo tail -f /var/log/syslog
Runs a command with elevated privileges.
sudo journalctl
Runs a command with elevated privileges.
sudo journalctl -u ssh
Runs a command with elevated privileges.
sudo journalctl -f
Runs a command with elevated privileges.
sudo journalctl --since "1 hour ago"
Runs a command with elevated privileges.
sudo logrotate -f /etc/logrotate.conf
Runs a command with elevated privileges.
sudo apt upgrade
Runs a command with elevated privileges.
sudo apt install package
Runs a command with elevated privileges.
sudo apt remove package
Runs a command with elevated privileges.
sudo apt autoremove
Runs a command with elevated privileges.
sudo apt search keyword
Runs a command with elevated privileges.
sudo yum update
Runs a command with elevated privileges.
sudo dnf update
Runs a command with elevated privileges.
sudo dnf install package
Runs a command with elevated privileges.
sudo dnf remove package
Runs a command with elevated privileges.
sudo unattended-upgrade --dry-run
Runs a command with elevated privileges.
sudo apt update && sudo apt upgrade -y
Runs a command with elevated privileges.
sudo dd if=/dev/sda of=/backup/disk_image.img bs=4M status=progress
Runs a command with elevated privileges.
sudo dd if=/dev/sda bs=4M | gzip > /backup/disk_image.img.gz
Runs a command with elevated privileges.
sudo gunzip -c /backup/disk_image.img.gz | dd of=/dev/sda bs=4M
Runs a command with elevated privileges.
sudo -u "$username" bash << EOF
Runs a Bash heredoc as the named user; the complete body and closing EOF are in the server-management chapter file.

=== sync ===
sync
Flushes pending filesystem writes to storage.
dd if=ubuntu.iso of=/dev/sdd bs=4M status=progress && sync
Flushes pending filesystem writes to storage.
SYNC
Flushes pending filesystem writes to storage.

=== system_dashboard.sh ===
./system_dashboard.sh
Runs the system_dashboard.sh shell-script example.

=== system_info.sh ===
./system_info.sh
Runs the system_info.sh shell-script example.

=== system_maintenance_test.sh ===
./system_maintenance_test.sh
Runs the system_maintenance_test.sh shell-script example.

=== system_monitor.sh ===
./system_monitor.sh
Runs the system_monitor.sh shell-script example.

=== systemctl ===
sudo apt update && sudo apt install nginx && sudo systemctl start nginx
Views or controls systemd services and units.
sudo -u charlie sudo systemctl status ssh
Views or controls systemd services and units.
systemctl status ssh
Views or controls systemd services and units.
systemctl status nginx
Views or controls systemd services and units.
systemctl status --all
Views or controls systemd services and units.
sudo systemctl start ssh
Views or controls systemd services and units.
sudo systemctl stop ssh
Views or controls systemd services and units.
sudo systemctl restart ssh
Views or controls systemd services and units.
sudo systemctl reload ssh
Views or controls systemd services and units.
sudo systemctl enable ssh
Views or controls systemd services and units.
sudo systemctl disable ssh
Views or controls systemd services and units.
sudo systemctl enable --now ssh
Views or controls systemd services and units.
systemctl list-units --type=service
Views or controls systemd services and units.
systemctl list-units --state=failed
Views or controls systemd services and units.
systemctl list-unit-files --type=service
Views or controls systemd services and units.
sudo systemctl daemon-reload
Views or controls systemd services and units.
sudo systemctl enable myapp
Views or controls systemd services and units.
sudo systemctl start myapp
Views or controls systemd services and units.
systemctl get-default
Views or controls systemd services and units.
sudo systemctl set-default multi-user.target
Views or controls systemd services and units.
sudo systemctl set-default graphical.target
Views or controls systemd services and units.
sudo systemctl isolate rescue.target
Views or controls systemd services and units.
sudo systemctl isolate multi-user.target
Views or controls systemd services and units.
systemctl status NetworkManager
Views or controls systemd services and units.
sudo systemctl status ssh
Views or controls systemd services and units.
systemctl enable nginx
Views or controls systemd services and units.
systemctl start nginx
Views or controls systemd services and units.
systemctl enable fail2ban
Views or controls systemd services and units.
systemctl start fail2ban
Views or controls systemd services and units.
systemctl is-active nginx ssh cron
Views or controls systemd services and units.
if systemctl is-active --quiet "$service"; then
Views or controls systemd services and units.

=== tail ===
tail filename.txt
Displays the end of a file or input stream.
tail -20 filename.txt
Displays the end of a file or input stream.
history | tail -5
Displays the end of a file or input stream.
history | tail -10
Displays the end of a file or input stream.
tail -f syslog
Displays the end of a file or input stream.
tail -f /var/log/*.log
Displays the end of a file or input stream.
tail -3
Displays the end of a file or input stream.
head -1 employees.csv && tail -n +2 employees.csv | cut -d, -f1,3
Displays the end of a file or input stream.
grep -v "^Name" employees.csv | \
cut -d, -f3 | \
sort -n | \
tail -3
Displays the end of a file or input stream.
grep -v "^Name" employees.csv | cut -d, -f3 | sort -n | tail -1
Displays the end of a file or input stream.
sudo grep "Failed password" /var/log/auth.log | tail -10
Displays the end of a file or input stream.
sudo tail -10 /var/log/auth.log | grep sudo
Displays the end of a file or input stream.
sudo grep "sudo:" /var/log/auth.log | tail -5
Displays the end of a file or input stream.
sudo grep "sshd.*Accepted" /var/log/auth.log | tail -5
Displays the end of a file or input stream.
mount | grep $(df . | tail -1 | awk '{print $1}')
Displays the end of a file or input stream.
sudo tail -f /var/log/syslog
Displays the end of a file or input stream.
df -h / | tail -1 | awk '{printf "Used: %s/%s (%s)\n", $3, $2, $5}'
Displays the end of a file or input stream.
tail -n 5 file.txt
Displays the end of a file or input stream.
tail -n +3 file.txt
Displays the end of a file or input stream.
ls -ltr /tmp | tail -n +2
Displays the end of a file or input stream.
tail -n 3 /var/log/dpkg.log
Displays the end of a file or input stream.
tail -n "$aantal" "$LOGFILE"
Displays the end of a file or input stream.

=== tar ===
tar -cf archive.tar file1 file2 directory/
Creates or extracts archive files.
tar -czf archive.tar.gz file1 file2 directory/
Creates or extracts archive files.
tar -czf archive.tgz file1 file2 directory/
Creates or extracts archive files.
tar -cjf archive.tar.bz2 file1 file2 directory/
Creates or extracts archive files.
tar -cJf archive.tar.xz file1 file2 directory/
Creates or extracts archive files.
tar -tf archive.tar
Creates or extracts archive files.
tar -tzf archive.tar.gz
Creates or extracts archive files.
tar -xf archive.tar
Creates or extracts archive files.
tar -xzf archive.tar.gz
Creates or extracts archive files.
tar -xzf archive.tar.gz -C /path/to/destination/
Creates or extracts archive files.
tar -xzf archive.tar.gz file1.txt directory/file2.txt
Creates or extracts archive files.
tar -czf home_backup_$(date +%Y%m%d).tar.gz ~
Creates or extracts archive files.
tar -czf backup.tar.gz --exclude='*.tmp' --exclude='*.log' /home/user/
Creates or extracts archive files.
tar -xzf large_archive.tar.gz -v
Creates or extracts archive files.
tar -czf archive.tar.gz files/ && tar -tzf archive.tar.gz
Creates or extracts archive files.
tar -czf - large_directory/ | split -b 1G - archive.tar.gz.part_
Creates or extracts archive files.
tar -cf project.tar project/
Creates or extracts archive files.
tar -czf project.tar.gz project/
Creates or extracts archive files.
tar -cjf project.tar.bz2 project/
Creates or extracts archive files.
tar -xzf project.tar.gz -C restore_test/
Creates or extracts archive files.
tar -czf clean_project.tar.gz --exclude='*.tmp' project/
Creates or extracts archive files.
tar -cvf project_verbose.tar project/
Creates or extracts archive files.
mkdir extract_tar && tar -xf project.tar -C extract_tar/
Creates or extracts archive files.
mkdir extract_bz2 && tar -xjf project.tar.bz2 -C extract_bz2/
Creates or extracts archive files.
tar -czf clean_project.tar.gz --exclude='*.tmp' --exclude='*~' project/
Creates or extracts archive files.
tar -tzf clean_project.tar.gz | grep -E '\.(tmp|~)$'
Creates or extracts archive files.
tar -czf source_only.tar.gz --exclude='docs' --exclude='config' project/
Creates or extracts archive files.
tar -czf docs_only.tar.gz project/docs/
Creates or extracts archive files.
tar -czf backup_$(date +%Y%m%d_%H%M%S).tar.gz \
--exclude-vcs \
--exclude='*.tmp' \
--exclude='*.log' \
~/important_project/
Creates or extracts archive files.
tar -xzf archive.tar.gz --keep-old-files
Creates or extracts archive files.
tar -czf test.tar.gz test.txt
Creates or extracts archive files.
tar -tzf test.tar.gz
Creates or extracts archive files.
tar -czf "$backup_file" "$folder"
Creates or extracts archive files.
tar -czf /backups/daily-$(date +%Y%m%d).tar.gz /home /etc
Creates or extracts archive files.
tar -czf backup-$(date +%Y%m%d).tar.gz /home /etc
Creates or extracts archive files.
tar --exclude='*.tmp' --exclude='*.log' -czf backup.tar.gz /home
Creates or extracts archive files.
tar -czf "$BACKUP_DIR/$(basename $dir)_$DATE.tar.gz" "$dir"
Creates or extracts archive files.
tar -czf "$BACKUP_DIR/config_backup_$(date +%Y%m%d).tar.gz" /etc
Creates or extracts archive files.

=== tee ===
ls -l | tee output.txt
Writes input to both a file and standard output.
ls -l | tee file1.txt file2.txt
Writes input to both a file and standard output.
date | tee -a logfile.txt
Writes input to both a file and standard output.
ls -la | tee directory_listing.txt | wc -l
Writes input to both a file and standard output.
cat /etc/passwd | tee users_backup.txt | head -5
Writes input to both a file and standard output.
echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
Writes input to both a file and standard output.
command | tee file.txt
Writes input to both a file and standard output.
command | tee file.txt | next
Writes input to both a file and standard output.
command | tee -a file.txt
Writes input to both a file and standard output.
ls -la /usr/share | tee listing.txt | sort -k5 -n
Writes input to both a file and standard output.
ls -la /usr/share | tee details.txt | sort -k5 -n
Writes input to both a file and standard output.
find /etc -name "*.conf" 2>/dev/null | tee conf_files.txt | wc -l
Writes input to both a file and standard output.

=== test_environment_setup.sh ===
./test_environment_setup.sh
Runs the test_environment_setup.sh shell-script example.

=== test_script.sh ===
./test_script.sh
Runs the test_script.sh shell-script example.

=== test_suid.sh ===
./test_suid.sh
Runs the test_suid.sh shell-script example.

=== time ===
time dd if=1MB.file of=copy_1K.file bs=1K
Measures how long a command takes to run.
time dd if=1MB.file of=copy_64K.file bs=64K
Measures how long a command takes to run.
time ls -la /etc
Measures how long a command takes to run.

=== timedatectl ===
sudo timedatectl set-time "2024-01-15 14:30:00"
Views or changes system time and time settings.

=== top ===
top
Displays live process and resource information.
top -o %CPU
Displays live process and resource information.
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'
Displays live process and resource information.

=== touch ===
touch filename.txt
Creates empty files or updates existing file timestamps.
touch file1.txt file2.txt file3.txt
Creates empty files or updates existing file timestamps.
touch notes.txt commands.txt practice.txt
Creates empty files or updates existing file timestamps.
touch my file.txt
Creates empty files or updates existing file timestamps.
touch "my file.txt"
Creates empty files or updates existing file timestamps.
touch 'my file.txt'
Creates empty files or updates existing file timestamps.
touch my\ file.txt
Creates empty files or updates existing file timestamps.
mkdir test; cd test; touch file.txt
Creates test, enters it, and then creates file.txt.
Creates empty files or updates existing file timestamps.
cd /tmp && mkdir test && cd test && touch file.txt || echo "Something failed"
Creates empty files or updates existing file timestamps.
touch file\ with\ spaces.txt
Creates empty files or updates existing file timestamps.
touch "important file.txt"
Creates empty files or updates existing file timestamps.
cd /tmp && \
mkdir lab5 && \
cd lab5 && \
touch file1.txt file2.txt && \
ls -la || \
echo "Something went wrong"
Creates empty files or updates existing file timestamps.
touch my\ important\ file.txt
Creates empty files or updates existing file timestamps.
touch 'another file.txt'
Creates empty files or updates existing file timestamps.
touch newfile.txt && echo "File created successfully"
Creates newfile.txt, then prints a confirmation if the file creation succeeds.
Creates empty files or updates existing file timestamps.
cd /tmp && \
mkdir lab5_existing && \
cd nonexistent_dir && \
touch file.txt || \
echo "Chain failed as expected"
Creates empty files or updates existing file timestamps.
touch file{1,2,3}.txt
Creates empty files or updates existing file timestamps.
touch {backup,config,log}.txt
Creates empty files or updates existing file timestamps.
touch file{1..10}.txt
Creates empty files or updates existing file timestamps.
touch test{001..100}.log
Creates empty files or updates existing file timestamps.
touch file{a..z}.txt
Creates empty files or updates existing file timestamps.
touch {backup,restore}_{2023,2024}.txt
Creates empty files or updates existing file timestamps.
touch {backup,config,temp}.log
Creates empty files or updates existing file timestamps.
touch test{a..e}.dat
Creates empty files or updates existing file timestamps.
touch image{01..05}.{jpg,png}
Creates empty files or updates existing file timestamps.
touch src/*.c docs/*.md test/*.py
Creates empty files or updates existing file timestamps.
touch src/main.c src/utils.c src/header.h
Creates empty files or updates existing file timestamps.
touch docs/readme.md docs/manual.pdf docs/changelog.txt
Creates empty files or updates existing file timestamps.
touch test/test1.py test/test2.py test/runner.sh
Creates empty files or updates existing file timestamps.
touch file{1..5}.{txt,log}
Creates empty files or updates existing file timestamps.
touch file{1..5}.txt
Creates empty files or updates existing file timestamps.
touch document{1..3}.pdf
Creates empty files or updates existing file timestamps.
touch image{1..2}.jpg
Creates empty files or updates existing file timestamps.
touch data{1..2}.csv
Creates empty files or updates existing file timestamps.
touch script{1..2}.sh
Creates empty files or updates existing file timestamps.
touch empty_file.txt
Creates empty files or updates existing file timestamps.
touch test_file
Creates empty files or updates existing file timestamps.
touch private/secret.txt shared/team.txt public/readme.txt
Creates empty files or updates existing file timestamps.
touch test_file.txt
Creates empty files or updates existing file timestamps.
touch ~/find_lab/docs/file{1..5}.txt
Creates empty files or updates existing file timestamps.
touch ~/find_lab/images/photo{1..3}.jpg
Creates empty files or updates existing file timestamps.
touch ~/find_lab/scripts/script{1..2}.sh
Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/app.log ~/find_lab/logs/error.log
Creates empty files or updates existing file timestamps.
touch test_umask_file
Creates empty files or updates existing file timestamps.
touch restrictive_file.txt
Creates empty files or updates existing file timestamps.
touch standard_file.txt
Creates empty files or updates existing file timestamps.
touch user1_file.txt
Creates empty files or updates existing file timestamps.
touch combined_file
Creates empty files or updates existing file timestamps.
touch ~/find_lab/docs/manual.pdf
Creates empty files or updates existing file timestamps.
touch ~/find_lab/docs/readme.md
Creates empty files or updates existing file timestamps.
touch ~/find_lab/images/image{4..6}.png
Creates empty files or updates existing file timestamps.
touch ~/find_lab/scripts/backup.py
Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/access.log
Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/debug.log
Creates empty files or updates existing file timestamps.
touch -t 202401150800 ~/find_lab/old_file.txt
Creates empty files or updates existing file timestamps.
touch ~/find_lab/new_file.txt
Creates empty files or updates existing file timestamps.
touch acl_test.txt
Creates empty files or updates existing file timestamps.
touch xattr_test.txt
Creates empty files or updates existing file timestamps.
touch selinux_test.txt
Creates empty files or updates existing file timestamps.

=== tr ===
echo $PATH | tr ':' '\n'
Translates or deletes characters in text.
echo $PATH | tr ':' '\n' | head -5
Translates or deletes characters in text.
ls -l /etc/passwd | tr -s ' ' | cut -d' ' -f5,9
Translates or deletes characters in text.
tr 'abc' 'xyz'
Translates or deletes characters in text.
echo "hello world" | tr 'a-z' 'A-Z'
Translates or deletes characters in text.
echo "hello world" | tr '[:lower:]' '[:upper:]'
Translates or deletes characters in text.
echo "HELLO WORLD" | tr 'A-Z' 'a-z'
Translates or deletes characters in text.
echo "hello world" | tr ' ' '_'
Translates or deletes characters in text.
echo "hello,world" | tr ',' ' '
Translates or deletes characters in text.
echo "$PATH" | tr ':' '\n'
Translates or deletes characters in text.
echo "hello world" | tr -d ' '
Translates or deletes characters in text.
echo "abc123def" | tr -d '0-9'
Translates or deletes characters in text.
echo "Hello123World!" | tr -d '[:digit:]'
Translates or deletes characters in text.
echo "Hello, World!" | tr -d '[:punct:]'
Translates or deletes characters in text.
tr -s ' '
Translates or deletes characters in text.
echo "aaaabbbbcccc" | tr -s 'abc'
Translates or deletes characters in text.
df -h | tr -s ' ' | cut -d' ' -f1,5
Translates or deletes characters in text.
tr -d '\r' < windows.txt > linux.txt
Translates or deletes characters in text.
tr '\t' ',' < data.tsv
Translates or deletes characters in text.
echo "file name with spaces.txt" | tr ' ' '_'
Translates or deletes characters in text.
tr -s '\n' < file.txt
Translates or deletes characters in text.
echo "Hello, World! 123" | tr -cd '[:alnum:]'
Translates or deletes characters in text.
echo "hello" | tr 'a-zA-Z' 'n-za-mN-ZA-M'
Translates or deletes characters in text.
tr '[:upper:]' '[:lower:]' |
tr -d '[:punct:]' |
Translates or deletes characters in text.
tr ' ' '\n' |
ps aux | sort -k4 -nr | head -5 | tr -s ' ' | cut -d' ' -f4,11
Translates or deletes characters in text.
tr '[:lower:]' '[:upper:]' < mixed_data.txt |
tr -d '()' |
Translates or deletes characters in text.
tr -s ' ' |
cut -d: -f1 /etc/passwd | head -5 | tr 'a-z' 'A-Z'
Translates or deletes characters in text.
cut -d: -f1 /etc/passwd | head -5 | tr '[:lower:]' '[:upper:]'
Translates or deletes characters in text.
echo $PATH | tr ':' '\n' | wc -l
Translates or deletes characters in text.
date +%F | tr -d '-'
Translates or deletes characters in text.
ls -l /etc/passwd /etc/group /etc/hostname | tr -s ' ' | cut -d' ' -f5,9
Translates or deletes characters in text.
awk '{for(i=1;i<=NF;i++) if($i ~ /@/) print $i}' mixed_data.txt | tr -d '()'
Translates or deletes characters in text.
tr '[:lower:]' '[:upper:]' < mixed_data.txt | \
tr -d '()' | \
tr -s ' '
Translates or deletes characters in text.
tr -d '[:digit:]' < mixed_data.txt
Translates or deletes characters in text.
tr '[:space:]' '_' < mixed_data.txt
Translates or deletes characters in text.
tr -c '[:alnum:]\n' ' ' < mixed_data.txt
Translates or deletes characters in text.
tr -cd '[:alpha:]' < mixed_data.txt | wc -c
Translates or deletes characters in text.
tr -cd '[:digit:]' < mixed_data.txt | wc -c
Translates or deletes characters in text.
awk '{print $6}' access.log | tr -d '"' | sort | uniq -c
Translates or deletes characters in text.
echo "name;age,city|country" | tr ';,|' '\t' | cut -f1,3
Translates or deletes characters in text.
echo "Hello World" | tr 'a-z' 'A-Z'
Translates or deletes characters in text.
echo "Hello World" | tr 'hello' 'HELLO'
Translates or deletes characters in text.
getent group sudo | cut -d: -f4 | tr ',' '\n'
Translates or deletes characters in text.
tr 'a-z' 'A-Z' < file.txt
Translates or deletes characters in text.
tr ' ' '_' < file.txt
Translates or deletes characters in text.
tr -d '\n' < file.txt
Translates or deletes characters in text.
tr -d ' ' < file.txt
Translates or deletes characters in text.
tr -s ' ' < file.txt
Translates or deletes characters in text.
tr 'a-z' 'A-Z' < names.txt > upper.txt
Translates or deletes characters in text.
tr -d '\n' < sentence.txt | tr ' ' '_' > oneline.txt
Translates or deletes characters in text.
tr -d ':' < data.txt
Translates or deletes characters in text.

=== traceroute ===
traceroute google.com
Shows the network path to a destination.

=== tree ===
tree project/ || find project/ -type f | sort
Displays directories in a tree layout.
tree restore_test/ || find restore_test/ -type f | sort
Displays directories in a tree layout.
tree ~/find_lab 2>/dev/null || find ~/find_lab -type f | sort
Displays directories in a tree layout.

=== true ===
while true; do
Returns a success status.
true
Returns a success status.

=== type ===
type command_name
Shows how the shell interprets a command name.
type ls
Shows how the shell interprets a command name.
type cd
Shows how the shell interprets a command name.
type -a command_name
Shows how the shell interprets a command name.
type ll
Shows how the shell interprets a command name.
type -a echo
Shows how the shell interprets a command name.
type bash
Shows how the shell interprets a command name.
type echo
Shows how the shell interprets a command name.
type -a test
Shows how the shell interprets a command name.
type -t ls
Shows how the shell interprets a command name.
type -t cd
Shows how the shell interprets a command name.
type grep >/dev/null && echo "grep available" || echo "grep not found"
Shows how the shell interprets a command name.
type ls cd echo which
Shows how the shell interprets a command name.
Type=simple
Shows how the shell interprets a command name.

=== ufw ===
sudo ufw status
Manages the uncomplicated firewall.
sudo ufw enable
Manages the uncomplicated firewall.
sudo ufw allow ssh
Manages the uncomplicated firewall.
sudo ufw allow 80/tcp
Manages the uncomplicated firewall.
sudo ufw deny 23/tcp
Manages the uncomplicated firewall.
ufw --force enable
Manages the uncomplicated firewall.
ufw allow ssh
Manages the uncomplicated firewall.
ufw allow http
Manages the uncomplicated firewall.
ufw allow https
Manages the uncomplicated firewall.

=== umask ===
umask
Views or sets default permission masks for new files.
umask -S
Views or sets default permission masks for new files.
umask 022
Views or sets default permission masks for new files.
umask 077
Views or sets default permission masks for new files.

=== unalias ===
unalias ll
Removes a defined command alias.
unalias grep
Removes a defined command alias.
unalias -a
Removes a defined command alias.
unalias c
Removes a defined command alias.
unalias ll h
Removes a defined command alias.

=== uname ===
uname -a
Displays operating-system and kernel information.

=== unattended-upgrade ===
sudo unattended-upgrade --dry-run
Installs package updates automatically.

=== uniq ===
cat file.txt | \
grep "pattern" | \
sort | \
uniq -c | \
sort -nr
Removes or reports adjacent duplicate lines.
sort fruit.txt | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
sort file.txt | uniq
Removes or reports adjacent duplicate lines.
sort file.txt | uniq -c
Removes or reports adjacent duplicate lines.
sort file.txt | uniq -d
Removes or reports adjacent duplicate lines.
sort file.txt | uniq -u
Removes or reports adjacent duplicate lines.
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
cut -d: -f7 /etc/passwd | sort | uniq | wc -l
Removes or reports adjacent duplicate lines.
cut -d: -f4 /etc/passwd | sort | uniq -d
Removes or reports adjacent duplicate lines.
grep "ERROR" log.txt | cut -d' ' -f4 | sort | uniq -c
Removes or reports adjacent duplicate lines.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c | sort -nr | head -3
Removes or reports adjacent duplicate lines.
grep "404" access.log | cut -d' ' -f1 | sort | uniq -c
Removes or reports adjacent duplicate lines.
uniq -c |
who | cut -d' ' -f1 | sort | uniq -c
Removes or reports adjacent duplicate lines.
grep -v "^Name" employees.csv | \
cut -d, -f2 | \
sort | \
uniq -c | \
sort -nr
Removes or reports adjacent duplicate lines.
grep -v "^Name" employees.csv | awk -F, '{print $2}' | sort | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
grep -o '@[a-zA-Z0-9.-]\+\.[a-zA-Z]\{2,\}' mixed_data.txt | sort | uniq -c
Removes or reports adjacent duplicate lines.
sed 's/^\([^:]*\):.*/\1/' mixed_data.txt | sort | uniq -c
Removes or reports adjacent duplicate lines.
who | awk '{print $1}' | sort | uniq | wc -l
Removes or reports adjacent duplicate lines.
awk '{print $1}' access.log | sort | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
awk '{print $6}' access.log | tr -d '"' | sort | uniq -c
Removes or reports adjacent duplicate lines.
echo -e "apple\nbanana\napple" | sort | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
sort file.txt | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
sort words.txt | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.
find /boot -type f 2>/dev/null | sed 's/.*\.//' | sort | uniq -c | sort -nr
Removes or reports adjacent duplicate lines.

=== unzip ===
unzip archive.zip
Extracts files from ZIP archives.
unzip archive.zip -d destination/
Extracts files from ZIP archives.
unzip -l archive.zip
Extracts files from ZIP archives.
unzip -t archive.zip
Extracts files from ZIP archives.
mkdir extract_zip && unzip project.zip -d extract_zip/
Extracts files from ZIP archives.

=== updatedb ===
sudo updatedb
Updates the database used by locate.

=== uptime ===
uptime
Displays system uptime and load averages.

=== user_environment_setup.sh ===
./user_environment_setup.sh sample
Runs the user_environment_setup.sh shell-script example.

=== useradd ===
sudo useradd -m -s /bin/bash newuser
Creates a user account.
sudo useradd -m -s /bin/bash -c "Alice Johnson" alice
Creates a user account.
sudo useradd -m -s /bin/bash -G sudo,developers newuser
Creates a user account.
sudo useradd -m -s /bin/bash alice
Creates a user account.
sudo useradd -m -s /bin/bash bob
Creates a user account.
sudo useradd -m -s /bin/bash charlie
Creates a user account.
sudo userdel username && sudo useradd -m username
Creates a user account.
sudo useradd -m -s /bin/bash testuser
Creates a user account.
if sudo useradd -m testuser 2>/dev/null; then
Creates a user account.
useradd -m -s /bin/bash -G developers "$user"
Creates a user account.
useradd -m -s /bin/bash -G webadmin webadmin
Creates a user account.
useradd -m -s /bin/bash -c "$fullname" "$username"
Creates a user account.

=== userdel ===
sudo userdel username
Deletes a user account.
sudo userdel -r username
Deletes a user account.
sudo userdel username && sudo useradd -m username
Deletes a user account.
sudo userdel -r testuser 2>/dev/null
Deletes a user account.

=== usermod ===
sudo usermod -aG developers username
Changes a user account.
sudo usermod -c "New Name" username
Changes a user account.
sudo usermod -s /bin/zsh username
Changes a user account.
sudo usermod -L username
Changes a user account.
sudo usermod -U username
Changes a user account.
sudo usermod -l newname oldname
Changes a user account.
sudo usermod -d /new/home -m username
Changes a user account.
sudo usermod -g newgroup username
Changes a user account.
sudo usermod -e 2027-06-30 username
Changes a user account.
sudo usermod -aG developers alice
Changes a user account.
sudo usermod -aG developers bob
Changes a user account.
sudo usermod -aG developers student
Changes a user account.
sudo usermod -aG developers "$user"
Changes a user account.
sudo usermod -aG sudo alice
Changes a user account.
sudo usermod -c "Alice Johnson" alice
Changes a user account.
sudo usermod -aG sudo bob
Changes a user account.
sudo usermod -aG testers charlie
Changes a user account.
sudo usermod -aG project-alpha alice
Changes a user account.
sudo usermod -aG project-alpha charlie
Changes a user account.
sudo usermod -L -s /usr/sbin/nologin username
Changes a user account.
sudo usermod -U -s /bin/bash username
Changes a user account.
sudo usermod -s /bin/zsh charlie
Changes a user account.
sudo usermod -e 2024-12-31 alice
Changes a user account.
sudo usermod -aG sudo username
Changes a user account.
sudo usermod -aG developers $USER
Changes a user account.
usermod -aG sudo webadmin
Changes a user account.

=== visudo ===
sudo visudo
Safely edits the sudoers configuration.
sudo visudo -f /etc/sudoers.d/charlie
Safely edits the sudoers configuration.
sudo visudo -c
Safely edits the sudoers configuration.

=== vmstat ===
vmstat 1
Reports memory, process, and system activity.
vmstat 1 10
Reports memory, process, and system activity.
vmstat -m
Reports memory, process, and system activity.

=== w ===
w
Displays logged-in users and their current activity.

=== wait ===
wait
Waits for background jobs or processes to finish.

=== wc ===
ls | wc -l
Counts lines, words, or bytes.
wc -l processes.txt
Counts lines, words, or bytes.
wc < textfile.txt
Counts lines, words, or bytes.
ls; wc -l *.txt; echo "Files processed"
Counts lines, words, or bytes.
ls **/*.{py,sh} 2>/dev/null | wc -l
Counts lines, words, or bytes.
ls *.txt | wc -l
Counts lines, words, or bytes.
ls file[1-3].* | wc -l
Counts lines, words, or bytes.
ls -la | tee directory_listing.txt | wc -l
Counts lines, words, or bytes.
wc /etc/hostname
Counts lines, words, or bytes.
wc file.txt
Counts lines, words, or bytes.
wc -l file.txt
Counts lines, words, or bytes.
wc -w file.txt
Counts lines, words, or bytes.
wc -c file.txt
Counts lines, words, or bytes.
wc -m file.txt
Counts lines, words, or bytes.
wc -l *.txt
Counts lines, words, or bytes.
wc -l /etc/passwd
Counts lines, words, or bytes.
wc -l < /etc/passwd
Counts lines, words, or bytes.
ps aux | wc -l
Counts lines, words, or bytes.
grep "error" log.txt | wc -l
Counts lines, words, or bytes.
ls /etc | wc -l
Counts lines, words, or bytes.
cut -d: -f7 /etc/passwd | sort | uniq | wc -l
Counts lines, words, or bytes.
grep "^$(date +%F)" /var/log/syslog | grep -i "error" | wc -l
Counts lines, words, or bytes.
cat /etc/passwd | wc -l
Counts lines, words, or bytes.
wc /etc/os-release
Counts lines, words, or bytes.
wc -l -w -c /etc/os-release
Counts lines, words, or bytes.
echo $PATH | tr ':' '\n' | wc -l
Counts lines, words, or bytes.
cut -d: -f7 /etc/passwd | sort -u | wc -l
Counts lines, words, or bytes.
comm -23 ~/users.txt ~/groups.txt | wc -l
Counts lines, words, or bytes.
wc -l sample.log
Counts lines, words, or bytes.
tr -cd '[:alpha:]' < mixed_data.txt | wc -c
Counts lines, words, or bytes.
tr -cd '[:digit:]' < mixed_data.txt | wc -c
Counts lines, words, or bytes.
who | awk '{print $1}' | sort | uniq | wc -l
Counts lines, words, or bytes.
who | wc -l
Counts lines, words, or bytes.
wc -lwc *.txt 2>/dev/null || echo "No .txt files found"
Counts lines, words, or bytes.
user_count=$(who | wc -l)
Counts lines, words, or bytes.
wc -l "$file"
Counts lines, words, or bytes.
count=$(ls *.$ext 2>/dev/null | wc -l)
Counts lines, words, or bytes.
wc -l *.sh
Counts lines, words, or bytes.
grep -E "/bin/(bash|sh|zsh|fish|csh|tcsh)$" /etc/passwd | wc -l
Counts lines, words, or bytes.
awk -F: '$3 < 1000 {print $1}' /etc/passwd | wc -l
Counts lines, words, or bytes.
awk -F: '$3 >= 1000 {print $1}' /etc/passwd | wc -l
Counts lines, words, or bytes.
group_count=$(groups "$user" 2>/dev/null | wc -w)
Counts lines, words, or bytes.
key_count=$(find "$home/.ssh" -name "*.pub" 2>/dev/null | wc -l)
Counts lines, words, or bytes.
find . -type f | wc -l
Counts lines, words, or bytes.
find . -name "*.txt" | wc -l
Counts lines, words, or bytes.
find ~/find_lab -type f | wc -l | xargs echo "Files created:"
Counts lines, words, or bytes.
wc -l security_report.txt
Counts lines, words, or bytes.
ss -tuln | wc -l
Counts lines, words, or bytes.
echo "Logged in users: $(who | wc -l)"
Counts lines, words, or bytes.
ps aux | grep bash | wc -l
Counts lines, words, or bytes.
grep -i "error" app.log | wc -l
Counts lines, words, or bytes.
ps -e --no-headers | wc -l
Counts lines, words, or bytes.
find /etc -type f 2>/dev/null | wc -l
Counts lines, words, or bytes.
ls /usr/bin | wc -l
Counts lines, words, or bytes.
find /etc -name "*.conf" 2>/dev/null | tee conf_files.txt | wc -l
Counts lines, words, or bytes.
echo "$(ps -e --no-headers | wc -l)@$(basename $SHELL)@$(hostname)" >> ~/processinfo.txt
Counts lines, words, or bytes.
echo "$USER:$(date +%Y-%m-%d):$(ls /etc | wc -l)" >> ~/sysinfo.txt
Counts lines, words, or bytes.
find /var/log -type f 2>/dev/null | wc -l
Counts lines, words, or bytes.
grep -i "error" /var/log/dpkg.log | wc -l
Counts lines, words, or bytes.

=== wget ===
wget https://example.com/file.txt
Downloads files from web or FTP URLs.
wget -O newname.txt https://example.com/file.txt
Downloads files from web or FTP URLs.
wget --progress=bar https://example.com/largefile.zip
Downloads files from web or FTP URLs.

=== whatis ===
whatis command
Displays a brief manual-page description.

=== whereis ===
whereis ls
Finds command binaries, source files, and manual pages.

=== which ===
which ls
Shows the executable selected from the PATH.
which command_name
Shows the executable selected from the PATH.
which python
Shows the executable selected from the PATH.
which cat
Shows the executable selected from the PATH.
which bash
Shows the executable selected from the PATH.
which hello.sh
Shows the executable selected from the PATH.
which python3
Shows the executable selected from the PATH.
which grep
Shows the executable selected from the PATH.
which python3 || echo "Python 3 not installed"
Shows the executable selected from the PATH.
which nonexistent
Shows the executable selected from the PATH.
which python3 && echo "Python3 found" || echo "Python3 not installed"
Shows the executable selected from the PATH.

=== who ===
who
Displays users currently logged in.
who am i
Displays users currently logged in.
who | cut -d' ' -f1 | sort | uniq -c
Displays users currently logged in.
who -u
Displays users currently logged in.
who | awk '{print $1}' | sort | uniq | wc -l
Displays users currently logged in.
who | wc -l
Displays users currently logged in.

=== whoami ===
whoami
Displays the current effective username.
pwd; date; whoami
Displays the current effective username.
sudo whoami
Displays the current effective username.
sudo -u bob sudo whoami
Displays the current effective username.
sudo -u alice sudo whoami
Displays the current effective username.

=== xargs ===
find . -type f | xargs file
Builds and runs commands using input items.
find . -type f -print0 | xargs -0 ls -la | head -5
Builds and runs commands using input items.
find . -name "*.txt" | xargs wc -l
Builds and runs commands using input items.
find ~/find_lab -type f | wc -l | xargs echo "Files created:"
Builds and runs commands using input items.
cat filenames.txt | xargs touch
Builds and runs commands using input items.
cat filenames.txt | xargs -n 1 touch ~/
Builds and runs commands using input items.
cat filenames.txt | xargs -I{} touch ~/{}
Builds and runs commands using input items.
cat newfiles.txt | xargs -I{} touch ~/{}
Builds and runs commands using input items.
cat dirs_to_remove.txt | xargs rmdir
Builds and runs commands using input items.

=== yum ===
sudo yum update
Installs, updates, or removes RPM-based packages.

=== zip ===
zip archive.zip file1 file2 directory/
Creates or updates ZIP archives.
zip -9 archive.zip file1 file2
Creates or updates ZIP archives.
zip archive.zip newfile.txt
Creates or updates ZIP archives.
zip -r project.zip project/
Creates or updates ZIP archives.

=== SCRIPTS ===
#!/bin/bash

echo "Code here"
# Prints text or variable values.
#!/bin/bash

echo "Starting backup at $(date)"
# Prints text or variable values.
#!/bin/bash

name="Linux User"
# Assigns a value to the name variable.
age=25
# Assigns a value to the age variable.

echo "Hello, $name"
# Prints text or variable values.
echo "You are $age years old"
# Prints text or variable values.
echo "File: ${name}.txt"
# Prints text or variable values.
name="Alice"
# Assigns a value to the name variable.
echo "Hello $name"
# Prints text or variable values.
echo 'Hello $name'
# Prints text or variable values.
#!/bin/bash

today=$(date +%F)
# Stores the formatted current date returned by date in today.
user_count=$(who | wc -l)
# Counts logged-in users and stores the result in user_count.
my_shell=$(grep "^$USER:" /etc/passwd | cut -d: -f7)
# Finds the account login shell and stores it in my_shell.

echo "Today is: $today"
# Prints text or variable values.
echo "Users logged in: $user_count"
# Prints text or variable values.
echo "My login shell: $my_shell"
# Prints text or variable values.
#!/bin/bash

a=5
# Assigns a value to the a variable.
b=3
# Assigns a value to the b variable.
echo "Sum: $((a + b))"
# Prints text or variable values.
echo "Product: $((a * b))"
# Prints text or variable values.
echo "Division: $((10 / 3))"
# Prints text or variable values.

counter=1
# Assigns a value to the counter variable.
counter=$((counter + 1))
# Stores the command output in the counter variable.
echo "Current user: $USER"
# Prints text or variable values.
echo "Home directory: $HOME"
# Prints text or variable values.
export MY_VAR="visible for child processes"
# Marks variables for inheritance by child processes.

username=${1:-guest}
# Assigns a value to the username variable.
#!/bin/bash

echo "What's your name?"
# Prints text or variable values.
read name
# Reads input into shell variables.
echo "Hello, $name!"
# Prints text or variable values.

read -p "Enter your age: " age
# Reads input into shell variables.
echo "You are $age years old"
# Prints text or variable values.
./ask.sh
#!/bin/bash

echo "Script name: $0"
# Prints text or variable values.
echo "Hello $1, you are $2 years old"
# Prints text or variable values.
echo "You gave $# arguments: $@"
# Prints text or variable values.
./greet.sh Alice 25
#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Usage: $0 <source> <destination>"
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi

source_file="$1"
# Assigns a value to the source_file variable.
destination="$2"
# Assigns a value to the destination variable.

cp "$source_file" "$destination"
# Copies files or directories.
echo "Copied $source_file to $destination"
# Prints text or variable values.
#!/bin/bash

read -p "Enter your age: " age
# Reads input into shell variables.

if [ "$age" -ge 18 ]; then
    echo "You are an adult"
# Prints text or variable values.
elif [ "$age" -ge 13 ]; then
    echo "You are a teenager"
# Prints text or variable values.
else
    echo "You are a child"
# Prints text or variable values.
fi
if [ "$age" -ge 18 ]; then
#!/bin/bash

file="/etc/passwd"
# Assigns a value to the file variable.

if [ -f "$file" ]; then
    echo "$file is a regular file"
# Prints text or variable values.
fi

if [ -d "$HOME/backup" ]; then
    echo "Backup folder exists"
# Prints text or variable values.
else
    echo "Creating backup folder"
# Prints text or variable values.
    mkdir "$HOME/backup"
# Creates directories.
fi
#!/bin/bash

read -p "Enter your name: " name
# Reads input into shell variables.

if [ -z "$name" ]; then
    echo "No name provided"
# Prints text or variable values.
elif [ "$name" = "admin" ]; then
    echo "Welcome, administrator!"
# Prints text or variable values.
else
    echo "Hello, $name"
# Prints text or variable values.
fi
if [ $# -lt 1 ]; then
    echo "Please give at least one argument"
# Prints text or variable values.
fi
if [ "$age" -ge 18 ] && [ "$age" -le 65 ]; then
    echo "Working age"
# Prints text or variable values.
fi

if [ "$name" = "admin" ] || [ "$name" = "root" ]; then
    echo "System administrator"
# Prints text or variable values.
fi

if [ ! -d "$HOME/backup" ]; then
    echo "There is no backup folder"
# Prints text or variable values.
fi
ls /etc > /dev/null
# Lists directory contents and file details.
echo $?
# Prints text or variable values.

ls /does-not-exist
# Lists directory contents and file details.
echo $?
# Prints text or variable values.
if [ ! -f "$1" ]; then
    echo "Error: file $1 does not exist"
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi
echo "File found"
# Prints text or variable values.
exit 0
# Ends the current shell or script.
for fruit in apple orange banana; do
     echo "I like $fruit"
# Prints text or variable values.
 done
#!/bin/bash

for fruit in apple orange banana; do
    echo "I like $fruit"
# Prints text or variable values.
done

for i in {1..5}; do
    echo "Number: $i"
# Prints text or variable values.
done

for file in *.txt; do
    echo "Processing: $file"
# Prints text or variable values.
    wc -l "$file"
# Counts lines, words, or bytes.
done
#!/bin/bash

for user in $(cut -d: -f1 /etc/passwd); do
    echo "User: $user"
# Prints text or variable values.
done
#!/bin/bash

counter=1
# Assigns a value to the counter variable.
while [ $counter -le 5 ]; do
    echo "Count: $counter"
# Prints text or variable values.
    counter=$((counter + 1))
# Stores the command output in the counter variable.
done
#!/bin/bash

while true; do
    read -p "Enter 'quit' to exit: " input
# Reads input into shell variables.
    if [ "$input" = "quit" ]; then
        break
    fi
    echo "You entered: $input"
# Prints text or variable values.
done
echo "Bye!"
# Prints text or variable values.
for i in {0..20..2}; do
    echo "Even number: $i"
# Prints text or variable values.
done

for ((i=1; i<=5; i++)); do
    echo "Counter: $i"
# Prints text or variable values.
done

while read -r line; do
    echo "Line: $line"
# Prints text or variable values.
done < /etc/hostname

until [ -f "/tmp/ready.flag" ]; do
    echo "Waiting for /tmp/ready.flag ..."
# Prints text or variable values.
    sleep 1
# Pauses execution for a specified time.
done
case $choice in
         date
# Displays or formats the current date and time.
         who
# Displays users currently logged in.
         echo "Invalid"
# Prints text or variable values.
#!/bin/bash

echo "1) Date and time"
# Prints text or variable values.
echo "2) Logged in users"
# Prints text or variable values.
echo "3) Disk usage"
# Prints text or variable values.
read -p "Enter your choice (1-3): " choice
# Reads input into shell variables.

case $choice in
        date
# Displays or formats the current date and time.
        who
# Displays users currently logged in.
        df -h
# Shows filesystem space usage.
        echo "Invalid choice: $choice"
# Prints text or variable values.
        exit 1
# Ends the current shell or script.
esac
#!/bin/bash

read -p "Enter a file extension: " ext
# Reads input into shell variables.

case $ext in
        echo "Text document"
# Prints text or variable values.
        echo "Image file"
# Prints text or variable values.
        echo "Audio file"
# Prints text or variable values.
        echo "Unknown file type"
# Prints text or variable values.
esac
#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <folder>"
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi

folder="$1"
# Assigns a value to the folder variable.
backup_dir="$HOME/backups"
# Assigns a value to the backup_dir variable.
today=$(date +%F)
# Stores the formatted current date returned by date in today.

if [ ! -d "$folder" ]; then
    echo "Error: $folder is not a directory"
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi

mkdir -p "$backup_dir"
# Creates directories.

backup_file="$backup_dir/$(basename "$folder")-$today.tar.gz"
# Stores the command output in the backup_file variable.
tar -czf "$backup_file" "$folder"
# Creates or extracts archive files.

echo "Backup created: $backup_file"
# Prints text or variable values.
./backup-folder.sh Documents
#!/bin/bash

for ext in txt pdf jpg sh; do
    count=$(ls *.$ext 2>/dev/null | wc -l)
# Stores the command output in the count variable.
    echo "$ext files: $count"
# Prints text or variable values.
done
./count-files.sh
 sh files: 1
# Runs commands or shell scripts with a POSIX-style shell.
bash -x ./backup-folder.sh Documents
Runs the backup script with tracing enabled so each executed command is printed.
# Runs commands or shell scripts with Bash.
#!/bin/bash

log_message() {
    echo "$(date '+%H:%M:%S') - $1"
# Prints text or variable values.
}

log_message "Script started"
# Runs the log_message command with the supplied arguments.
log_message "Doing some work ..."
# Runs the log_message command with the supplied arguments.
log_message "Script finished"
# Runs the log_message command with the supplied arguments.
cat > greeting.sh << 'EOF'
# Displays or combines file contents.

echo "Hello! Welcome to shell scripting!"
echo "Today is: $(date)"
echo "You are logged in as: $USER"
echo "Your home directory is: $HOME"
EOF

chmod +x greeting.sh
# Changes file or directory permissions.
./greeting.sh

cat > interactive.sh << 'EOF'
# Displays or combines file contents.

read -p "What's your name? " name
read -p "What's your favorite color? " color

echo "Hello, $name!"
echo "Your favorite color is $color."
echo "Nice to meet you!"
EOF

chmod +x interactive.sh
# Changes file or directory permissions.
./interactive.sh
mkdir script_test && cd script_test
# Creates directories.
touch file{1..5}.txt
# Creates empty files or updates existing file timestamps.
touch document{1..3}.pdf
# Creates empty files or updates existing file timestamps.
touch image{1..2}.jpg
# Creates empty files or updates existing file timestamps.

cat > count_files.sh << 'EOF'
# Displays or combines file contents.

echo "File Statistics for: $(pwd)"
echo "===================="

for ext in txt pdf jpg; do
    count=$(ls *.$ext 2>/dev/null | wc -l)
    echo "$ext files: $count"
done

echo "===================="
echo "Total files: $(ls -1 | wc -l)"
EOF

chmod +x count_files.sh
# Changes file or directory permissions.
./count_files.sh
cat > file_checker.sh << 'EOF'
# Displays or combines file contents.

if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_or_directory>"
    exit 1
fi

TARGET="$1"

echo "Checking: $TARGET"
echo "=================="

if [ -e "$TARGET" ]; then
    echo "✓ Exists"

    if [ -f "$TARGET" ]; then
        echo "✓ Is a file"
        echo "  Size: $(wc -c < "$TARGET") bytes"

        if [ -r "$TARGET" ]; then
            echo "  ✓ Readable"
        fi

        if [ -w "$TARGET" ]; then
            echo "  ✓ Writable"
        fi

        if [ -x "$TARGET" ]; then
            echo "  ✓ Executable"
        fi

    elif [ -d "$TARGET" ]; then
        echo "✓ Is a directory"
        file_count=$(ls -1 "$TARGET" 2>/dev/null | wc -l)
        echo "  Contains: $file_count items"
    fi
else
    echo "✗ Does not exist"
fi
EOF

chmod +x file_checker.sh
# Changes file or directory permissions.

./file_checker.sh count_files.sh
./file_checker.sh .
./file_checker.sh nonexistent
cat > system_monitor.sh << 'EOF'
# Displays or combines file contents.

echo "System Monitor"
echo "============="

for i in {1..5}; do
    echo "Iteration $i/5"
    echo "Time: $(date)"
    echo "Load: $(cut -d' ' -f1-3 /proc/loadavg)"
    echo "Memory used: $(free -m | grep '^Mem:' | tr -s ' ' | cut -d' ' -f3) MB"
    echo "---"

    if [ $i -lt 5 ]; then
        sleep 2
    fi
done

echo "Monitoring complete!"
EOF

chmod +x system_monitor.sh
# Changes file or directory permissions.
./system_monitor.sh
cat > greeting.sh << 'EOF'
# Displays or combines file contents.

echo "Hello! Welcome to shell scripting!"
echo "Today is: $(date)"
echo "You are logged in as: $USER"
echo "Your home directory is: $HOME"
echo "Current directory: $(pwd)"
echo "System uptime: $(uptime -p)"
EOF

chmod +x greeting.sh
# Changes file or directory permissions.
./greeting.sh

cat > interactive.sh << 'EOF'
# Displays or combines file contents.

echo "=== User Information Collector ==="
read -p "What's your name? " name
read -p "What's your favorite color? " color
read -p "What's your age? " age

echo
echo "=== Summary ==="
echo "Hello, $name!"
echo "Your favorite color is $color."
echo "You are $age years old."
echo "Nice to meet you!"

echo "Creating profile file..."
cat > user_profile.txt << PROFILE
Name: $name
Favorite Color: $color
Age: $age
Date Created: $(date)
PROFILE

echo "Profile saved to user_profile.txt"
EOF

chmod +x interactive.sh
# Changes file or directory permissions.

cat > system_info.sh << 'EOF'
# Displays or combines file contents.

echo "=== System Information ==="
echo "Hostname: $(hostname)"
echo "Operating System: $(uname -o)"
echo "Kernel Version: $(uname -r)"
echo "Architecture: $(uname -m)"
echo "Current User: $USER"
echo "Shell: $SHELL"
echo "Home Directory: $HOME"
echo "Current Path: $PWD"
echo "Date and Time: $(date)"
echo "Uptime: $(uptime -p)"
echo "Load Average: $(uptime | awk -F'load average:' '{print $2}')"

echo
echo "=== Memory Information ==="
free -h

echo
echo "=== Disk Usage ==="
df -h | head -5

echo
echo "=== Network Information ==="
hostname -I | awk '{print "IP Address: " $1}'
EOF

chmod +x system_info.sh
# Changes file or directory permissions.
./system_info.sh
mkdir script_test && cd script_test
# Creates directories.
touch file{1..5}.txt
# Creates empty files or updates existing file timestamps.
touch document{1..3}.pdf
# Creates empty files or updates existing file timestamps.
touch image{1..2}.jpg
# Creates empty files or updates existing file timestamps.
touch data{1..2}.csv
# Creates empty files or updates existing file timestamps.
touch script{1..2}.sh
# Creates empty files or updates existing file timestamps.

echo "Text content" > file1.txt
# Prints text or variable values.
echo "More text" > file2.txt
# Prints text or variable values.
echo "PDF content" > document1.pdf
# Prints text or variable values.
echo "Image data" > image1.jpg
# Prints text or variable values.

cat > count_files.sh << 'EOF'
# Displays or combines file contents.

echo "File Statistics for: $(pwd)"
echo "===================="
echo "Generated on: $(date)"
echo

total_files=0

for ext in txt pdf jpg csv sh; do
    count=$(ls *.$ext 2>/dev/null | wc -l)
    echo "$ext files: $count"
    total_files=$((total_files + count))
done

echo "===================="
echo "Total files: $total_files"
echo "Directory size: $(du -sh . | cut -f1)"

echo
echo "Largest files:"
ls -lhS | head -6

echo
echo "=== File Details ==="
for ext in txt pdf jpg; do
    files=$(ls *.$ext 2>/dev/null)
    if [ -n "$files" ]; then
        echo
        echo "$ext files:"
        for file in $files; do
            size=$(stat -c%s "$file" 2>/dev/null || echo "0")
            echo "  $file ($size bytes)"
        done
    fi
done
EOF

chmod +x count_files.sh
# Changes file or directory permissions.
./count_files.sh

cat > analyze_files.sh << 'EOF'
# Displays or combines file contents.

echo "=== Advanced File Analysis ==="
echo "Directory: $(pwd)"
echo "Analysis Date: $(date)"
echo

count_by_extension() {
    local ext="$1"
    find . -name "*.$ext" -type f 2>/dev/null | wc -l
}

size_by_extension() {
    local ext="$1"
    find . -name "*.$ext" -type f -exec stat -c%s {} \; 2>/dev/null | \
        awk '{sum+=$1} END {print (sum ? sum : 0)}'
}

extensions=("txt" "pdf" "jpg" "csv" "sh" "log")

echo "Extension | Count | Total Size (bytes)"
echo "----------|-------|------------------"

for ext in "${extensions[@]}"; do
    count=$(count_by_extension "$ext")
    size=$(size_by_extension "$ext")
    printf "%-9s | %-5s | %-15s\n" "$ext" "$count" "$size"
done

echo
echo "=== File Age Analysis ==="
echo "Files modified in last 24 hours:"
find . -type f -mtime -1 | wc -l

echo "Files older than 7 days:"
find . -type f -mtime +7 | wc -l

echo
echo "=== Permission Analysis ==="
echo "Executable files:"
find . -type f -executable | wc -l

echo "Readable files:"
find . -type f -readable | wc -l

echo "Writable files:"
find . -type f -writable | wc -l

echo
echo "=== Empty Files ==="
empty_files=$(find . -type f -empty)
if [ -n "$empty_files" ]; then
    echo "Empty files found:"
    echo "$empty_files"
else
    echo "No empty files found"
fi
EOF

chmod +x analyze_files.sh
# Changes file or directory permissions.
./analyze_files.sh
cat > file_checker.sh << 'EOF'
# Displays or combines file contents.

if [ $# -eq 0 ]; then
    echo "Usage: $0 <file_or_directory>"
    echo "This script analyzes files and directories"
    exit 1
fi

TARGET="$1"

echo "Checking: $TARGET"
echo "=================="

if [ -e "$TARGET" ]; then
    echo "✓ Exists"

    if [ -f "$TARGET" ]; then
        echo "✓ Is a file"

        if command -v stat >/dev/null 2>&1; then
            size=$(stat -c%s "$TARGET" 2>/dev/null || stat -f%z "$TARGET" 2>/dev/null)
            echo "  Size: $size bytes"
        else
            size=$(ls -l "$TARGET" | awk '{print $5}')
            echo "  Size: $size bytes"
        fi

        if [ -r "$TARGET" ]; then
            echo "  ✓ Readable"
        else
            echo "  ✗ Not readable"
        fi

        if [ -w "$TARGET" ]; then
            echo "  ✓ Writable"
        else
            echo "  ✗ Not writable"
        fi

        if [ -x "$TARGET" ]; then
            echo "  ✓ Executable"
        else
            echo "  ✗ Not executable"
        fi

        if [ -s "$TARGET" ]; then
            echo "  ✓ Contains data"
        else
            echo "  ⚠ Empty file"
        fi

        if command -v file >/dev/null 2>&1; then
            file_type=$(file -b "$TARGET")
            echo "  Type: $file_type"
        fi

    elif [ -d "$TARGET" ]; then
        echo "✓ Is a directory"

        if [ -r "$TARGET" ]; then
            file_count=$(ls -1 "$TARGET" 2>/dev/null | wc -l)
            echo "  Contains: $file_count items"

            dir_count=$(find "$TARGET" -maxdepth 1 -type d 2>/dev/null | wc -l)
            dir_count=$((dir_count - 1))  # Subtract the directory itself
            file_count_actual=$(find "$TARGET" -maxdepth 1 -type f 2>/dev/null | wc -l)

            echo "  Subdirectories: $dir_count"
            echo "  Files: $file_count_actual"
        else
            echo "  ✗ Cannot read directory contents"
        fi

        if [ -r "$TARGET" ]; then
            echo "  ✓ Readable"
        else
            echo "  ✗ Not readable"
        fi

        if [ -w "$TARGET" ]; then
            echo "  ✓ Writable"
        else
            echo "  ✗ Not writable"
        fi

        if [ -x "$TARGET" ]; then
            echo "  ✓ Accessible"
        else
            echo "  ✗ Not accessible"
        fi

    elif [ -L "$TARGET" ]; then
        echo "✓ Is a symbolic link"

        if command -v readlink >/dev/null 2>&1; then
            link_target=$(readlink "$TARGET")
            echo "  Points to: $link_target"

            if [ -e "$link_target" ]; then
                echo "  ✓ Link target exists"
            else
                echo "  ✗ Broken link"
            fi
        fi

    else
        echo "✓ Is a special file (device, socket, etc.)"
    fi

    echo
    echo "Timestamps:"
    if command -v stat >/dev/null 2>&1; then
        echo "  Modified: $(stat -c %y "$TARGET" 2>/dev/null || stat -f %Sm "$TARGET" 2>/dev/null)"
        echo "  Accessed: $(stat -c %x "$TARGET" 2>/dev/null || stat -f %Sa "$TARGET" 2>/dev/null)"
    else
        echo "  Modified: $(ls -l "$TARGET" | awk '{print $6, $7, $8}')"
    fi

else
    echo "✗ Does not exist"

    parent_dir=$(dirname "$TARGET")
    if [ -d "$parent_dir" ]; then
        echo "  Parent directory exists: $parent_dir"
        if [ -w "$parent_dir" ]; then
            echo "  ✓ Parent directory is writable"
        else
            echo "  ✗ Parent directory is not writable"
        fi
    else
        echo "  ✗ Parent directory does not exist: $parent_dir"
    fi
fi

echo
echo "Analysis completed at: $(date)"
EOF

chmod +x file_checker.sh
# Changes file or directory permissions.

echo "Testing file_checker.sh with different targets:"
# Prints text or variable values.
./file_checker.sh count_files.sh
./file_checker.sh .
./file_checker.sh nonexistent

touch empty_file.txt
# Creates empty files or updates existing file timestamps.
echo "content" > content_file.txt
# Prints text or variable values.
ln -s content_file.txt link_file.txt
# Creates hard links or symbolic links.

./file_checker.sh empty_file.txt
./file_checker.sh content_file.txt
./file_checker.sh link_file.txt
cat > system_monitor.sh << 'EOF'
# Displays or combines file contents.

echo "System Monitor"
echo "============="
echo "Starting monitoring at: $(date)"
echo

get_memory_usage() {
    if command -v free >/dev/null 2>&1; then
        free | grep '^Mem:' | awk '{printf "%.1f%%", $3/$2 * 100}'
    else
        echo "N/A"
    fi
}

get_load_average() {
    if [ -f /proc/loadavg ]; then
        cat /proc/loadavg | cut -d' ' -f1-3
    else
        uptime | awk -F'load average:' '{print $2}' | sed 's/^[[:space:]]*//'
    fi
}

get_disk_usage() {
    df -h / 2>/dev/null | tail -1 | awk '{print $5}' || echo "N/A"
}

for i in {1..5}; do
    echo "=== Iteration $i/5 ==="
    echo "Time: $(date)"
    echo "Load Average: $(get_load_average)"
    echo "Memory Usage: $(get_memory_usage)"
    echo "Disk Usage (/): $(get_disk_usage)"

    if command -v ps >/dev/null 2>&1; then
        top_process=$(ps aux --sort=-%cpu | head -2 | tail -1 | awk '{print $11}')
        cpu_usage=$(ps aux --sort=-%cpu | head -2 | tail -1 | awk '{print $3}')
        echo "Top CPU Process: $top_process ($cpu_usage%)"
    fi

    if command -v ps >/dev/null 2>&1; then
        process_count=$(ps aux | wc -l)
        echo "Active Processes: $process_count"
    fi

    echo "---"

    if [ $i -lt 5 ]; then
        echo "Waiting 2 seconds..."
        sleep 2
        echo
    fi
done

echo
echo "Monitoring complete!"
echo "Final report generated at: $(date)"

echo
echo "=== Summary Report ==="
echo "Monitoring Duration: 10 seconds (5 iterations)"
echo "System: $(hostname)"
echo "User: $USER"
echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
EOF

chmod +x system_monitor.sh
# Changes file or directory permissions.
./system_monitor.sh

cat > loop_examples.sh << 'EOF'
# Displays or combines file contents.

echo "=== For Loop Examples ==="

echo "Counting 1 to 5:"
for i in {1..5}; do
    echo "Number: $i"
done

echo
echo "Counting by 2s from 2 to 10:"
for i in {2..10..2}; do
    echo "Even number: $i"
done

echo
echo "Looping through files:"
for file in *.sh; do
    if [ -f "$file" ]; then
        echo "Script: $file ($(wc -l < "$file") lines)"
    fi
done

echo
echo "=== While Loop Examples ==="

counter=1
echo "While loop counting to 3:"
while [ $counter -le 3 ]; do
    echo "Counter: $counter"
    counter=$((counter + 1))
done

echo
echo "Reading file line by line:"
if [ -f "/etc/passwd" ]; then
    echo "First 3 users from /etc/passwd:"
    head -3 /etc/passwd | while read line; do
        username=$(echo "$line" | cut -d: -f1)
        uid=$(echo "$line" | cut -d: -f3)
        echo "User: $username (UID: $uid)"
    done
fi

echo
echo "=== Until Loop Example ==="

countdown=3
echo "Countdown using until loop:"
until [ $countdown -eq 0 ]; do
    echo "T-minus $countdown"
    countdown=$((countdown - 1))
    sleep 1
done
echo "Liftoff!"

echo
echo "=== Nested Loop Example ==="

echo "Multiplication table (3x3):"
for i in {1..3}; do
    for j in {1..3}; do
        result=$((i * j))
        printf "%d x %d = %d  " $i $j $result
    done
    echo  # New line after each row
done

echo
echo "=== Loop Control Examples ==="

echo "Using break and continue:"
for i in {1..10}; do
    if [ $i -eq 3 ]; then
        echo "Skipping $i"
        continue
    fi
    if [ $i -eq 8 ]; then
        echo "Breaking at $i"
        break
    fi
    echo "Processing $i"
done
EOF

chmod +x loop_examples.sh
# Changes file or directory permissions.
./loop_examples.sh
cat > advanced_script.sh << 'EOF'
# Displays or combines file contents.

set -euo pipefail  # Exit on error, undefined variables, pipe failures

LOG_FILE="script.log"
DEBUG=false

log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

debug() {
    if [ "$DEBUG" = true ]; then
        log "DEBUG" "$*"
    fi
}

handle_error() {
    local exit_code=$?
    local line_number=$1
    log "ERROR" "Script failed at line $line_number with exit code $exit_code"
    exit $exit_code
}

trap 'handle_error $LINENO' ERR

main() {
    log "INFO" "Script started"

    if create_backup_directory; then
        log "INFO" "Backup directory created successfully"
    else
        log "ERROR" "Failed to create backup directory"
        return 1
    fi

    process_files "*.txt"

    log "INFO" "Script completed successfully"
}

create_backup_directory() {
    local backup_dir="backup_$(date +%Y%m%d_%H%M%S)"

    debug "Creating backup directory: $backup_dir"

    if mkdir "$backup_dir"; then
        echo "Backup directory created: $backup_dir"
        return 0
    else
        return 1
    fi
}

process_files() {
    local pattern="$1"
    local count=0

    debug "Processing files matching pattern: $pattern"

    for file in $pattern; do
        if [ -f "$file" ]; then
            log "INFO" "Processing file: $file"
            count=$((count + 1))
            sleep 0.1
        fi
    done

    log "INFO" "Processed $count files"
}

while getopts "dh" opt; do
    case $opt in
        d)
            DEBUG=true
            log "INFO" "Debug mode enabled"
            ;;
        h)
            echo "Usage: $0 [-d] [-h]"
            echo "  -d  Enable debug mode"
            echo "  -h  Show this help"
            exit 0
            ;;
        \?)
            log "ERROR" "Invalid option: -$OPTARG"
            exit 1
            ;;
    esac
done

main "$@"
EOF

chmod +x advanced_script.sh
# Changes file or directory permissions.
./advanced_script.sh -d
echo '#!/bin/bash' > test_script.sh
# Prints text or variable values.
echo 'echo "Hello"' >> test_script.sh
# Prints text or variable values.
chmod +x test_script.sh
# Changes file or directory permissions.
./test_script.sh

name="John"
# Assigns a value to the name variable.
echo "Hello $name"
# Prints text or variable values.
echo 'Hello $name'
# Prints text or variable values.

current_date=$(date)
# Stores the command output in the current_date variable.
current_date=`date`
# Assigns a value to the current_date variable.
echo "Today is $current_date"
# Prints text or variable values.

./non_existent_command
echo "Exit code: $?"
# Prints text or variable values.

true
# Returns a success status.
echo "Exit code: $?"
# Prints text or variable values.

file="test.txt"
# Assigns a value to the file variable.
[ -f "$file" ] && echo "File exists" || echo "File doesn't exist"
[ -r "$file" ] && echo "File is readable"
[ -w "$file" ] && echo "File is writable"
[ -x "$file" ] && echo "File is executable"
echo "=== Testing Scripts ==="
# Prints text or variable values.

if [ -x greeting.sh ]; then
    echo "✓ greeting.sh is executable"
# Prints text or variable values.
else
    echo "✗ greeting.sh is not executable"
# Prints text or variable values.
fi

if [ -x count_files.sh ]; then
    echo "✓ count_files.sh is executable"
# Prints text or variable values.
else
    echo "✗ count_files.sh is not executable"
# Prints text or variable values.
fi

if [ -x file_checker.sh ]; then
    echo "✓ file_checker.sh is executable"
# Prints text or variable values.
else
    echo "✗ file_checker.sh is not executable"
# Prints text or variable values.
fi

if [ -x system_monitor.sh ]; then
    echo "✓ system_monitor.sh is executable"
# Prints text or variable values.
else
    echo "✗ system_monitor.sh is not executable"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "=== Script Line Counts ==="
# Prints text or variable values.
wc -l *.sh
# Counts lines, words, or bytes.

echo
# Prints text or variable values.
echo "=== Quick Functionality Test ==="
# Prints text or variable values.
echo "Testing file_checker.sh with current directory:"
# Prints text or variable values.
./file_checker.sh . | head -10
#!/bin/bash

echo "=== Security Audit Report: $(date) ==="
# Prints text or variable values.

echo "=== SUID files in /usr ==="
# Prints text or variable values.
find /usr -perm -4000 -type f 2>/dev/null
# Searches for files and directories by criteria.

echo "=== World-writable files in /home ==="
# Prints text or variable values.
find /home -perm -002 -type f 2>/dev/null | head -20
# Searches for files and directories by criteria.

echo "=== Files without an existing owner ==="
# Prints text or variable values.
find /home -nouser 2>/dev/null
# Searches for files and directories by criteria.

echo "=== Large files (>100MB) in /home ==="
# Prints text or variable values.
find /home -size +100M -exec ls -lh {} \; 2>/dev/null
# Searches for files and directories by criteria.

echo "=== System files changed in the last 24 hours ==="
# Prints text or variable values.
find /etc -mtime -1 -type f 2>/dev/null
# Searches for files and directories by criteria.

echo "=== Audit complete ==="
# Prints text or variable values.
mkdir ~/permission_lab
# Creates directories.
cd ~/permission_lab
# Changes the current directory.
mkdir private shared public
# Creates directories.
touch private/secret.txt shared/team.txt public/readme.txt
# Creates empty files or updates existing file timestamps.

echo "Top secret information" > private/secret.txt
# Prints text or variable values.
echo "Team collaboration file" > shared/team.txt
# Prints text or variable values.
echo "Public documentation" > public/readme.txt
# Prints text or variable values.

ls -la
# Lists directory contents and file details.
ls -la private/ shared/ public/
# Lists directory contents and file details.

chmod 700 private/
# Changes file or directory permissions.
chmod 600 private/secret.txt
# Changes file or directory permissions.

chmod 770 shared/
# Changes file or directory permissions.
chmod 660 shared/team.txt
# Changes file or directory permissions.

chmod 755 public/
# Changes file or directory permissions.
chmod 644 public/readme.txt
# Changes file or directory permissions.

echo "=== Permission Verification ==="
# Prints text or variable values.
ls -la
# Lists directory contents and file details.
echo
# Prints text or variable values.
echo "Private directory contents:"
# Prints text or variable values.
ls -la private/
# Lists directory contents and file details.
echo
# Prints text or variable values.
echo "Shared directory contents:"
# Prints text or variable values.
ls -la shared/
# Lists directory contents and file details.
echo
# Prints text or variable values.
echo "Public directory contents:"
# Prints text or variable values.
ls -la public/
# Lists directory contents and file details.

echo
# Prints text or variable values.
echo "=== Access Testing ==="
# Prints text or variable values.

echo "Reading private file as owner:"
# Prints text or variable values.
cat private/secret.txt
# Displays or combines file contents.

echo "Reading public file:"
# Prints text or variable values.
cat public/readme.txt
# Displays or combines file contents.

echo
# Prints text or variable values.
echo "=== Numeric Permissions ==="
# Prints text or variable values.
stat -c "%a %n" private/ private/secret.txt
# Displays file or filesystem metadata.
stat -c "%a %n" shared/ shared/team.txt
# Displays file or filesystem metadata.
stat -c "%a %n" public/ public/readme.txt
# Displays file or filesystem metadata.

echo
# Prints text or variable values.
echo "=== Creating Test User for Access Testing ==="
# Prints text or variable values.
if sudo useradd -m testuser 2>/dev/null; then
    echo "Test user created successfully"
# Prints text or variable values.

    echo "Testing access as testuser:"
# Prints text or variable values.

    sudo -u testuser cat private/secret.txt 2>&1 || echo "Expected: Permission denied for private file"
# Runs the -u command with the supplied arguments.

    sudo -u testuser cat public/readme.txt 2>&1 && echo "Success: Public file accessible"
# Runs the -u command with the supplied arguments.

    sudo userdel -r testuser 2>/dev/null
# Deletes a user account.
    echo "Test user cleaned up"
# Prints text or variable values.
else
    echo "Cannot create test user (sudo required), skipping access tests"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "=== Additional Permission Examples ==="
# Prints text or variable values.

umask 077
# Views or sets default permission masks for new files.
touch restrictive_file.txt
# Creates empty files or updates existing file timestamps.
ls -la restrictive_file.txt
# Lists directory contents and file details.

umask 022
# Views or sets default permission masks for new files.
touch standard_file.txt
# Creates empty files or updates existing file timestamps.
ls -la standard_file.txt
# Lists directory contents and file details.

chmod u+x shared/team.txt
# Changes file or directory permissions.
chmod g-w shared/team.txt
# Changes file or directory permissions.
chmod o+r private/secret.txt
# Changes file or directory permissions.
chmod o-r private/secret.txt
# Changes file or directory permissions.

ls -la shared/team.txt private/secret.txt
# Lists directory contents and file details.

chmod 660 shared/team.txt
# Changes file or directory permissions.
chmod 600 private/secret.txt
# Changes file or directory permissions.

echo "Permissions reset to original values"
# Prints text or variable values.
echo "=== Setting up Shared Project Directory ==="
# Prints text or variable values.

sudo mkdir -p /opt/shared_project
# Creates directories.

sudo groupadd developers 2>/dev/null || echo "Developers group already exists"
# Creates a group account.

sudo chgrp developers /opt/shared_project
# Changes a file or directory group owner.

sudo chmod 2775 /opt/shared_project
# Changes file or directory permissions.

ls -ld /opt/shared_project
# Lists directory contents and file details.

stat -c "%a %n" /opt/shared_project
# Displays file or filesystem metadata.

echo "=== Testing SGID Functionality ==="
# Prints text or variable values.

sudo usermod -aG developers $USER
# Changes a user account.

cd /opt/shared_project
# Changes the current directory.

touch test_file.txt
# Creates empty files or updates existing file timestamps.
echo "Test content" > test_file.txt
# Prints text or variable values.

ls -la test_file.txt
# Lists directory contents and file details.

stat -c "File: %n, Group: %G" test_file.txt
# Displays file or filesystem metadata.

mkdir test_subdir
# Creates directories.
ls -ld test_subdir
# Lists directory contents and file details.

echo
# Prints text or variable values.
echo "=== Setting up Sticky Bit Directory ==="
# Prints text or variable values.

mkdir ~/temp_shared
# Creates directories.
chmod 1777 ~/temp_shared
# Changes file or directory permissions.

ls -ld ~/temp_shared
# Lists directory contents and file details.

stat -c "%a %n" ~/temp_shared
# Displays file or filesystem metadata.

echo "=== Testing Sticky Bit ==="
# Prints text or variable values.

cd ~/temp_shared
# Changes the current directory.

touch user1_file.txt
# Creates empty files or updates existing file timestamps.
echo "User 1 content" > user1_file.txt
# Prints text or variable values.

echo "Sticky bit prevents users from deleting others' files"
# Prints text or variable values.

ls -la user1_file.txt
# Lists directory contents and file details.

echo
# Prints text or variable values.
echo "=== Additional Special Permissions ==="
# Prints text or variable values.

cd ~/permission_lab
# Changes the current directory.

echo '#!/bin/bash' > test_suid.sh
# Prints text or variable values.
echo 'echo "Running as: $(whoami)"' >> test_suid.sh
# Prints text or variable values.
echo 'echo "Real user: $USER"' >> test_suid.sh
# Prints text or variable values.
chmod 4755 test_suid.sh
# Changes file or directory permissions.

ls -la test_suid.sh
# Lists directory contents and file details.

./test_suid.sh

chmod 755 test_suid.sh
# Changes file or directory permissions.

echo
# Prints text or variable values.
echo "=== Special Permission Summary ==="
# Prints text or variable values.
echo "SUID (4000): Runs with file owner's privileges"
# Prints text or variable values.
echo "SGID (2000): Runs with file group's privileges (files) or inherits group (directories)"
# Prints text or variable values.
echo "Sticky (1000): Only file owner can delete files in directory"
# Prints text or variable values.

mkdir special_examples
# Creates directories.
cd special_examples
# Changes the current directory.

echo '#!/bin/bash' > sgid_script.sh
# Prints text or variable values.
echo 'echo "Group ID: $(id -g)"' >> sgid_script.sh
# Prints text or variable values.
chmod 2755 sgid_script.sh
# Changes file or directory permissions.

touch combined_file
# Creates empty files or updates existing file timestamps.
chmod 6644 combined_file
# Changes file or directory permissions.
chmod 7644 combined_file
# Changes file or directory permissions.

ls -la sgid_script.sh combined_file
# Lists directory contents and file details.

cd ~/permission_lab
# Changes the current directory.
rm -rf special_examples
# Removes files or directories.
echo "=== Creating Test Environment ==="
# Prints text or variable values.

mkdir -p ~/find_lab/{docs,images,scripts,logs}
# Creates directories.

touch ~/find_lab/docs/file{1..5}.txt
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/images/photo{1..3}.jpg
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/scripts/script{1..2}.sh
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/app.log ~/find_lab/logs/error.log
# Creates empty files or updates existing file timestamps.

touch ~/find_lab/docs/manual.pdf
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/docs/readme.md
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/images/image{4..6}.png
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/scripts/backup.py
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/access.log
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/logs/debug.log
# Creates empty files or updates existing file timestamps.

echo "This is a text document" > ~/find_lab/docs/file1.txt
# Prints text or variable values.
echo "#!/bin/bash" > ~/find_lab/scripts/script1.sh
# Prints text or variable values.
echo "echo 'Hello World'" >> ~/find_lab/scripts/script1.sh
# Prints text or variable values.
echo "Error: Database connection failed" > ~/find_lab/logs/error.log
# Prints text or variable values.
echo "INFO: Application started" > ~/find_lab/logs/app.log
# Prints text or variable values.

chmod +x ~/find_lab/scripts/*.sh
# Changes file or directory permissions.
chmod +x ~/find_lab/scripts/*.py
# Changes file or directory permissions.

echo "Test environment created:"
# Prints text or variable values.
tree ~/find_lab 2>/dev/null || find ~/find_lab -type f | sort
# Displays directories in a tree layout.

echo
# Prints text or variable values.
echo "=== Basic find Commands ==="
# Prints text or variable values.

cd ~/find_lab
# Changes the current directory.

echo "All .txt files:"
# Prints text or variable values.
find . -name "*.txt"
# Searches for files and directories by criteria.

find $(pwd) -name "*.txt"
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Executable files:"
# Prints text or variable values.
find . -executable -type f
# Searches for files and directories by criteria.

find . -type f -perm -111
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with content:"
# Prints text or variable values.
find . -size +0c
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Empty files:"
# Prints text or variable values.
find . -size 0
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Regular files only:"
# Prints text or variable values.
find . -type f | wc -l
# Searches for files and directories by criteria.

echo "Directories only:"
# Prints text or variable values.
find . -type d
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Advanced find Commands ==="
# Prints text or variable values.

echo "Detailed listing of .log files:"
# Prints text or variable values.
find . -name "*.log" -exec ls -la {} \;
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Content of .log files:"
# Prints text or variable values.
find . -name "*.log" -exec echo "=== {} ===" \; -exec cat {} \;
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Text files larger than 10 bytes:"
# Prints text or variable values.
find . -name "*.txt" -size +10c
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with 755 permissions:"
# Prints text or variable values.
find . -type f -perm 755
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files writable by owner:"
# Prints text or variable values.
find . -type f -perm -u+w
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Time-based Searches ==="
# Prints text or variable values.

touch -t 202401150800 ~/find_lab/old_file.txt
# Creates empty files or updates existing file timestamps.
touch ~/find_lab/new_file.txt
# Creates empty files or updates existing file timestamps.

echo "Files modified in last minute:"
# Prints text or variable values.
find . -type f -mmin -1
# Searches for files and directories by criteria.

echo "Files modified in last hour:"
# Prints text or variable values.
find . -type f -mtime -1
# Searches for files and directories by criteria.

echo "Files older than 1 day:"
# Prints text or variable values.
find . -type f -mtime +1
# Searches for files and directories by criteria.

echo "Files accessed today:"
# Prints text or variable values.
find . -type f -atime 0
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Complex find Operations ==="
# Prints text or variable values.

echo "Setting executable permissions on shell scripts:"
# Prints text or variable values.
find . -name "*.sh" -exec chmod 755 {} \;
# Searches for files and directories by criteria.

find . -name "*.sh" -exec ls -la {} \;
# Searches for files and directories by criteria.

mkdir backup
# Creates directories.
echo "Backing up log files:"
# Prints text or variable values.
find . -name "*.log" -exec cp {} backup/ \;
# Searches for files and directories by criteria.
ls -la backup/
# Lists directory contents and file details.

echo "Number of .txt files:"
# Prints text or variable values.
find . -name "*.txt" | wc -l
# Searches for files and directories by criteria.

echo "Files with sizes:"
# Prints text or variable values.
find . -type f -exec echo "{} : $(stat -c%s {} 2>/dev/null || echo 0) bytes" \;
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files sorted by size:"
# Prints text or variable values.
find . -type f -exec stat -c "%s %n" {} \; | sort -n
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Using find with xargs ==="
# Prints text or variable values.

echo "File types using xargs:"
# Prints text or variable values.
find . -type f | xargs file
# Searches for files and directories by criteria.

echo "Safe xargs with unusual filenames:"
# Prints text or variable values.
find . -type f -print0 | xargs -0 ls -la | head -5
# Searches for files and directories by criteria.

echo "Total lines in all .txt files:"
# Prints text or variable values.
find . -name "*.txt" | xargs wc -l
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Boolean Operations ==="
# Prints text or variable values.

echo "Files ending in .txt OR .log:"
# Prints text or variable values.
find . \( -name "*.txt" -o -name "*.log" \)
# Searches for files and directories by criteria.

echo "Executable .sh files:"
# Prints text or variable values.
find . -name "*.sh" -executable
# Searches for files and directories by criteria.

echo "Files NOT ending in .txt:"
# Prints text or variable values.
find . -type f ! -name "*.txt"
# Searches for files and directories by criteria.

echo "Large executable files OR small text files:"
# Prints text or variable values.
find . \( -type f -executable -size +50c \) -o \( -name "*.txt" -size -100c \)
# Searches for files and directories by criteria.
echo "=== Security Audit ==="
# Prints text or variable values.

echo "SUID files in /usr:"
# Prints text or variable values.
sudo find /usr -perm -4000 -type f 2>/dev/null | head -10
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "SGID files in /usr:"
# Prints text or variable values.
sudo find /usr -perm -2000 -type f 2>/dev/null | head -10
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with both SUID and SGID:"
# Prints text or variable values.
sudo find /usr -perm -6000 -type f 2>/dev/null
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "World-writable files in /tmp:"
# Prints text or variable values.
find /tmp -perm -002 -type f 2>/dev/null | head -10
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "World-writable directories without sticky bit:"
# Prints text or variable values.
find /tmp -type d -perm -002 ! -perm -1000 2>/dev/null
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with no owner in /home:"
# Prints text or variable values.
sudo find /home -nouser 2>/dev/null | head -5
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with no group:"
# Prints text or variable values.
sudo find /home -nogroup 2>/dev/null | head -5
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "=== Critical File Permissions ==="
# Prints text or variable values.

echo "Important system files:"
# Prints text or variable values.
ls -la /etc/passwd /etc/shadow /etc/group /etc/sudoers 2>/dev/null
# Lists directory contents and file details.

if [ -f /etc/ssh/sshd_config ]; then
    echo
# Prints text or variable values.
    echo "SSH daemon configuration:"
# Prints text or variable values.
    ls -la /etc/ssh/sshd_config
# Lists directory contents and file details.
fi

echo
# Prints text or variable values.
echo "Crontab files:"
# Prints text or variable values.
ls -la /etc/crontab 2>/dev/null
# Lists directory contents and file details.
ls -la /var/spool/cron/crontabs/* 2>/dev/null | head -3
# Lists directory contents and file details.

echo
# Prints text or variable values.
echo "=== umask Settings ==="
# Prints text or variable values.

echo "Current umask: $(umask)"
# Prints text or variable values.
echo "Current umask (symbolic): $(umask -S)"
# Prints text or variable values.

touch test_umask_file
# Creates empty files or updates existing file timestamps.
mkdir test_umask_dir
# Creates directories.
echo "Files created with current umask:"
# Prints text or variable values.
ls -la test_umask_*
# Lists directory contents and file details.

echo
# Prints text or variable values.
echo "umask 022 creates files with 644 permissions"
# Prints text or variable values.
echo "umask 002 creates files with 664 permissions"
# Prints text or variable values.
echo "umask 077 creates files with 600 permissions"
# Prints text or variable values.

echo
# Prints text or variable values.
echo "=== Advanced Security Checks ==="
# Prints text or variable values.

echo "Large files in /tmp (over 100MB):"
# Prints text or variable values.
find /tmp -type f -size +100M 2>/dev/null | head -5
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Recently modified files in /etc (last 7 days):"
# Prints text or variable values.
sudo find /etc -type f -mtime -7 2>/dev/null | head -10
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Files with 777 permissions (potential security risk):"
# Prints text or variable values.
find /home -type f -perm 777 2>/dev/null | head -5
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Hidden files in /home directories:"
# Prints text or variable values.
sudo find /home -name ".*" -type f 2>/dev/null | head -10
# Searches for files and directories by criteria.

echo
# Prints text or variable values.
echo "Executable files in /tmp:"
# Prints text or variable values.
find /tmp -type f -executable 2>/dev/null | head -5
# Searches for files and directories by criteria.

if command -v getcap >/dev/null 2>&1; then
    echo
# Prints text or variable values.
    echo "Files with capabilities:"
# Prints text or variable values.
    sudo find /usr -type f -exec getcap {} \; 2>/dev/null | grep -v "=" | head -5
# Searches for files and directories by criteria.
fi

echo
# Prints text or variable values.
echo "=== Security Report Summary ==="
# Prints text or variable values.

cat > security_report.txt << EOF
# Displays or combines file contents.
Security Audit Report
Generated: $(date)
User: $USER
System: $(hostname)

SUID Files Found: $(sudo find /usr -perm -4000 -type f 2>/dev/null | wc -l)
SGID Files Found: $(sudo find /usr -perm -2000 -type f 2>/dev/null | wc -l)
World-writable Files in /tmp: $(find /tmp -perm -002 -type f 2>/dev/null | wc -l)
Orphaned Files in /home: $(sudo find /home -nouser 2>/dev/null | wc -l)

Current umask: $(umask)

Critical File Permissions:
$(ls -la /etc/passwd /etc/shadow /etc/group /etc/sudoers 2>/dev/null)

Recommendations:
- Review SUID/SGID files regularly
- Monitor world-writable files
- Check for orphaned files
- Verify umask settings are appropriate
- Audit file permissions on critical system files
EOF

echo "Security report saved to security_report.txt"
# Prints text or variable values.
cat security_report.txt
# Displays or combines file contents.

rm -f test_umask_*
# Removes files or directories.
if command -v setfacl >/dev/null 2>&1; then
    echo "=== Access Control Lists (ACL) ==="
# Prints text or variable values.

    touch acl_test.txt
# Creates empty files or updates existing file timestamps.
    echo "Test content" > acl_test.txt
# Prints text or variable values.

    setfacl -m u:alice:rw acl_test.txt 2>/dev/null || echo "ACL not supported or user alice doesn't exist"
# Sets file access-control lists.

    getfacl acl_test.txt 2>/dev/null || echo "ACL not supported"
# Displays file access-control lists.

    rm -f acl_test.txt
# Removes files or directories.
fi

if command -v attr >/dev/null 2>&1; then
    echo
# Prints text or variable values.
    echo "=== Extended Attributes ==="
# Prints text or variable values.

    touch xattr_test.txt
# Creates empty files or updates existing file timestamps.

    rm -f xattr_test.txt
# Removes files or directories.
fi

if command -v getenforce >/dev/null 2>&1 && [ "$(getenforce 2>/dev/null)" != "Disabled" ]; then
    echo
# Prints text or variable values.
    echo "=== SELinux Security Context ==="
# Prints text or variable values.

    touch selinux_test.txt
# Creates empty files or updates existing file timestamps.
    ls -Z selinux_test.txt 2>/dev/null || echo "SELinux context not available"
# Lists directory contents and file details.
    rm -f selinux_test.txt
# Removes files or directories.
fi
ls -la filename
# Lists directory contents and file details.
ls -ld directory/
# Lists directory contents and file details.

ls -la script.sh
# Lists directory contents and file details.
chmod +x script.sh
# Changes file or directory permissions.

mount | grep $(df . | tail -1 | awk '{print $1}')
# Attaches a filesystem to the directory tree.

locate filename
# Finds paths using the locate database.
sudo updatedb
# Updates the database used by locate.
echo "=== Lab Verification ==="
# Prints text or variable values.

echo "Permission lab directory:"
# Prints text or variable values.
if [ -d ~/permission_lab ]; then
    echo "✓ Permission lab directory exists"
# Prints text or variable values.
    ls -la ~/permission_lab/ | head -5
# Lists directory contents and file details.
else
    echo "✗ Permission lab directory missing"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "Find lab directory:"
# Prints text or variable values.
if [ -d ~/find_lab ]; then
    echo "✓ Find lab directory exists"
# Prints text or variable values.
    find ~/find_lab -type f | wc -l | xargs echo "Files created:"
# Searches for files and directories by criteria.
else
    echo "✗ Find lab directory missing"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "Special permissions test:"
# Prints text or variable values.
if [ -d /opt/shared_project ]; then
    echo "✓ Shared project directory exists"
# Prints text or variable values.
    ls -ld /opt/shared_project
# Lists directory contents and file details.
else
    echo "✗ Shared project directory missing"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "Security audit files:"
# Prints text or variable values.
if [ -f security_report.txt ]; then
    echo "✓ Security report generated"
# Prints text or variable values.
    wc -l security_report.txt
# Counts lines, words, or bytes.
else
    echo "✗ Security report missing"
# Prints text or variable values.
fi

echo
# Prints text or variable values.
echo "To clean up lab files:"
# Prints text or variable values.
echo "rm -rf ~/permission_lab ~/find_lab"
# Prints text or variable values.
echo "sudo rm -rf /opt/shared_project"
# Prints text or variable values.
echo "rm -f security_report.txt"
# Prints text or variable values.
#!/bin/bash
tar -czf /backups/daily-$(date +%Y%m%d).tar.gz /home /etc
# Creates or extracts archive files.

sudo chmod +x /etc/cron.daily/backup
# Changes file or directory permissions.
ip addr show
# Displays or configures network interfaces and routes.
ip a
# Displays or configures network interfaces and routes.
ifconfig
# Displays or configures network interfaces.

ip route show
# Displays or configures network interfaces and routes.
route -n
# Displays or changes IP routing information.

netstat -tuln
# Displays network connections and routing information.
ss -tuln
# Displays socket and network-connection information.
ss -tup
# Displays socket and network-connection information.

nslookup google.com
# Queries DNS servers for name or address records.
dig google.com
# Queries DNS records.
host google.com
# Looks up DNS information for a host.

ping google.com
# Tests reachability to a network host.
ping -c 4 google.com
# Tests reachability to a network host.
traceroute google.com
# Shows the network path to a destination.
sudo ip addr add 192.168.1.100/24 dev eth0
# Displays or configures network interfaces and routes.
sudo ip route add default via 192.168.1.1
# Displays or configures network interfaces and routes.

sudo ip link set eth0 up
# Displays or configures network interfaces and routes.
sudo ip link set eth0 down
# Displays or configures network interfaces and routes.

systemctl status NetworkManager
# Views or controls systemd services and units.
nmcli device status
# Controls NetworkManager from the command line.
sudo systemctl status ssh
# Views or controls systemd services and units.
sudo systemctl start ssh
# Views or controls systemd services and units.

who
# Displays users currently logged in.
w
# Displays logged-in users and their current activity.
last
# Displays recent login records.

sudo ufw status
# Manages the uncomplicated firewall.
sudo ufw enable
# Manages the uncomplicated firewall.
sudo ufw allow ssh
# Manages the uncomplicated firewall.
sudo ufw allow 80/tcp
# Manages the uncomplicated firewall.
sudo ufw deny 23/tcp
# Manages the uncomplicated firewall.
/var/log/syslog
/var/log/auth.log
/var/log/kern.log
/var/log/dpkg.log

sudo tail -f /var/log/syslog
# Displays the end of a file or input stream.
sudo journalctl
# Displays logs collected by systemd-journald.
sudo journalctl -u ssh
# Displays logs collected by systemd-journald.
sudo journalctl -f
# Displays logs collected by systemd-journald.
sudo journalctl --since "1 hour ago"
# Displays logs collected by systemd-journald.

sudo logrotate -f /etc/logrotate.conf
# Rotates, compresses, and manages log files.
sudo apt update
# Installs, updates, or removes Debian-based packages.
sudo apt upgrade
# Installs, updates, or removes Debian-based packages.
sudo apt install package
# Installs, updates, or removes Debian-based packages.
sudo apt remove package
# Installs, updates, or removes Debian-based packages.
sudo apt autoremove
# Installs, updates, or removes Debian-based packages.
sudo apt search keyword
# Installs, updates, or removes Debian-based packages.

sudo yum update
# Installs, updates, or removes RPM-based packages.
sudo dnf update
# Installs, updates, or removes Fedora-family packages.
sudo dnf install package
# Installs, updates, or removes Fedora-family packages.
sudo dnf remove package
# Installs, updates, or removes Fedora-family packages.
sudo unattended-upgrade --dry-run
# Installs package updates automatically.

sudo apt update && sudo apt upgrade -y
# Installs, updates, or removes Debian-based packages.

cat /etc/os-release
# Displays or combines file contents.
uname -a
# Displays operating-system and kernel information.

dpkg -l
# Installs or inspects Debian packages.
rpm -qa
# Installs, queries, or removes RPM packages.
tar -czf backup-$(date +%Y%m%d).tar.gz /home /etc
# Creates or extracts archive files.

rsync -av --delete /home/ /backup/home/
# Synchronizes files and directories locally or remotely.
rsync -av /home/ user@backup-server:/backups/home/
# Synchronizes files and directories locally or remotely.

tar --exclude='*.tmp' --exclude='*.log' -czf backup.tar.gz /home
# Creates or extracts archive files.
#!/bin/bash
BACKUP_DIR="/backups"
# Assigns a value to the BACKUP_DIR variable.
DATE=$(date +%Y%m%d_%H%M%S)
# Stores the command output in the DATE variable.
SOURCE_DIRS="/home /etc /opt"
# Assigns a value to the SOURCE_DIRS variable.

for dir in $SOURCE_DIRS; do
    if [ -d "$dir" ]; then
        tar -czf "$BACKUP_DIR/$(basename $dir)_$DATE.tar.gz" "$dir"
# Creates or extracts archive files.
        echo "Backed up $dir"
# Prints text or variable values.
    fi
done

find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 -delete
# Searches for files and directories by criteria.
mysqldump -u root -p database_name > backup.sql
# Exports a MySQL database as SQL statements.
mysqldump -u root -p --all-databases > all_databases.sql
# Exports a MySQL database as SQL statements.

mysql -u root -p database_name < backup.sql
# Connects to or runs queries against a MySQL server.
sudo dd if=/dev/sda of=/backup/disk_image.img bs=4M status=progress
# Copies and converts data in blocks.

sudo dd if=/dev/sda bs=4M | gzip > /backup/disk_image.img.gz
# Copies and converts data in blocks.

sudo gunzip -c /backup/disk_image.img.gz | dd of=/dev/sda bs=4M
# Decompresses gzip files.
top
# Displays live process and resource information.
htop
# Interactively monitors processes and resource use.
vmstat 1 10
# Reports memory, process, and system activity.
sar -u 1 10
# Collects or reports system activity statistics.

free -h
# Displays memory and swap usage.
cat /proc/meminfo
# Displays or combines file contents.
vmstat -m
# Reports memory, process, and system activity.

iostat -x 1 10
# Reports CPU and input/output statistics.
top -o %CPU
# Displays live process and resource information.
ps aux --sort=-%cpu | head -10
# Displays process information.

ps aux --sort=-%mem | head -10
# Displays process information.

df -h
# Shows filesystem space usage.
du -sh /* | sort -hr
# Shows disk usage for files and directories.
lsof | grep deleted
# Lists open files and the processes using them.

lsof -p PID
# Lists open files and the processes using them.
#!/bin/bash

RED='\033[0;31m'
# Assigns a value to the RED variable.
GREEN='\033[0;32m'
# Assigns a value to the GREEN variable.
YELLOW='\033[1;33m'
# Assigns a value to the YELLOW variable.
NC='\033[0m'
# Assigns a value to the NC variable.

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
# Prints text or variable values.
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
# Prints text or variable values.
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
# Prints text or variable values.
}

check_root() {
    if [ "$EUID" -ne 0 ]; then
        log_error "This script must be run as root"
# Runs the log_error command with the supplied arguments.
        exit 1
# Ends the current shell or script.
    fi
}

setup_users() {
    log_info "Setting up users and groups..."
# Runs the log_info command with the supplied arguments.

    groupadd -f developers
# Creates a group account.
    groupadd -f webadmin
# Creates a group account.

    for user in alice bob charlie; do
        if ! id "$user" &>/dev/null; then
            useradd -m -s /bin/bash -G developers "$user"
# Creates a user account.
            echo "$user:password123" | chpasswd
# Prints text or variable values.
            log_info "Created user: $user"
# Runs the log_info command with the supplied arguments.
        fi
    done

    if ! id "webadmin" &>/dev/null; then
        useradd -m -s /bin/bash -G webadmin webadmin
# Creates a user account.
        echo "webadmin:webpass123" | chpasswd
# Prints text or variable values.
        usermod -aG sudo webadmin
# Changes a user account.
        log_info "Created webadmin user"
# Runs the log_info command with the supplied arguments.
    fi
}

setup_project_directory() {
    log_info "Setting up project directory..."
# Runs the log_info command with the supplied arguments.

    PROJECT_DIR="/opt/shared_project"
# Assigns a value to the PROJECT_DIR variable.
    mkdir -p "$PROJECT_DIR"
# Creates directories.
    chgrp developers "$PROJECT_DIR"
# Changes a file or directory group owner.
    chmod 2775 "$PROJECT_DIR"
# Changes file or directory permissions.

    mkdir -p "$PROJECT_DIR"/{src,docs,config,logs}
# Creates directories.
    chgrp -R developers "$PROJECT_DIR"
# Changes a file or directory group owner.
    chmod -R 2775 "$PROJECT_DIR"
# Changes file or directory permissions.

    log_info "Project directory created: $PROJECT_DIR"
# Runs the log_info command with the supplied arguments.
}

setup_web_server() {
    log_info "Setting up web server..."
# Runs the log_info command with the supplied arguments.

    apt update
# Installs, updates, or removes Debian-based packages.
    apt install -y nginx
# Installs, updates, or removes Debian-based packages.

    cat > /var/www/html/index.html << 'EOF'
# Displays or combines file contents.
<!DOCTYPE html>
<html>
<head>
    <title>Linux Course Server</title>
</head>
<body>
    <h1>Welcome to Linux Administration</h1>
    <p>This server demonstrates Linux concepts learned in class.</p>
    <p>Server time: <script>document.write(new Date());</script></p>
</body>
</html>
EOF

    chown -R www-data:www-data /var/www/html
# Changes file or directory ownership.
    chmod -R 644 /var/www/html
# Changes file or directory permissions.
    find /var/www/html -type d -exec chmod 755 {} \;
# Searches for files and directories by criteria.

    systemctl enable nginx
# Views or controls systemd services and units.
    systemctl start nginx
# Views or controls systemd services and units.

    log_info "Web server configured and started"
# Runs the log_info command with the supplied arguments.
}

setup_monitoring() {
    log_info "Setting up system monitoring..."
# Runs the log_info command with the supplied arguments.

    cat > /usr/local/bin/system-monitor.sh << 'EOF'
# Displays or combines file contents.

LOG_FILE="/var/log/system-monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

{
    echo "=== System Status - $DATE ==="
    echo "Uptime: $(uptime)"
    echo "Memory: $(free -h | grep '^Mem:' | awk '{print $3"/"$2}')"
    echo "Disk: $(df -h / | tail -1 | awk '{print $5}')"
    echo "Load: $(uptime | awk -F'load average:' '{print $2}')"
    echo "Active users: $(who | wc -l)"
    echo "Top processes:"
    ps aux --sort=-%cpu | head -5
    echo "==========================================="
} >> "$LOG_FILE"

DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Disk usage is ${DISK_USAGE}%" | mail -s "Disk Alert" root
fi
EOF

    chmod +x /usr/local/bin/system-monitor.sh
# Changes file or directory permissions.

    echo "*/5 * * * * /usr/local/bin/system-monitor.sh" | crontab -
# Prints text or variable values.

    log_info "Monitoring setup complete"
# Runs the log_info command with the supplied arguments.
}

setup_backup() {
    log_info "Setting up backup system..."
# Runs the log_info command with the supplied arguments.

    BACKUP_DIR="/backups"
# Assigns a value to the BACKUP_DIR variable.
    mkdir -p "$BACKUP_DIR"
# Creates directories.

    cat > /usr/local/bin/daily-backup.sh << 'EOF'
# Displays or combines file contents.

BACKUP_DIR="/backups"
DATE=$(date +%Y%m%d_%H%M%S)
LOG_FILE="/var/log/backup.log"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

BACKUP_DIRS="/etc /home /opt/shared_project"

for dir in $BACKUP_DIRS; do
    if [ -d "$dir" ]; then
        BACKUP_NAME="$(basename $dir)_$DATE.tar.gz"
        if tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$dir" 2>/dev/null; then
            log_message "Backup successful: $BACKUP_NAME"
        else
            log_message "Backup failed: $dir"
        fi
    fi
done

find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 -delete
log_message "Backup cleanup completed"
EOF

    chmod +x /usr/local/bin/daily-backup.sh
# Changes file or directory permissions.

    echo "0 2 * * * /usr/local/bin/daily-backup.sh" >> /var/spool/cron/crontabs/root
# Prints text or variable values.

    log_info "Backup system configured"
# Runs the log_info command with the supplied arguments.
}

apply_security() {
    log_info "Applying security measures..."
# Runs the log_info command with the supplied arguments.

    apt update && apt upgrade -y
# Installs, updates, or removes Debian-based packages.

    apt install -y fail2ban ufw
# Installs, updates, or removes Debian-based packages.

    ufw --force enable
# Manages the uncomplicated firewall.
    ufw allow ssh
# Manages the uncomplicated firewall.
    ufw allow http
# Manages the uncomplicated firewall.
    ufw allow https
# Manages the uncomplicated firewall.

    systemctl enable fail2ban
# Views or controls systemd services and units.
    systemctl start fail2ban
# Views or controls systemd services and units.

    chmod 644 /etc/passwd
# Changes file or directory permissions.
    chmod 600 /etc/shadow
# Changes file or directory permissions.
    chmod 644 /etc/group
# Changes file or directory permissions.

    log_info "Security hardening completed"
# Runs the log_info command with the supplied arguments.
}

generate_report() {
    log_info "Generating system report..."
# Runs the log_info command with the supplied arguments.

    REPORT_FILE="/tmp/system-setup-report.txt"
# Assigns a value to the REPORT_FILE variable.

    {
        echo "=== Linux System Setup Report ==="
# Prints text or variable values.
        echo "Generated: $(date)"
# Prints text or variable values.
        echo
# Prints text or variable values.
        echo "=== System Information ==="
# Prints text or variable values.
        uname -a
# Displays operating-system and kernel information.
        cat /etc/os-release | head -5
# Displays or combines file contents.
        echo
# Prints text or variable values.
        echo "=== Users and Groups ==="
# Prints text or variable values.
        echo "Regular users:"
# Prints text or variable values.
        awk -F: '$3 >= 1000 {print $1}' /etc/passwd
# Selects and transforms text using patterns and fields.
        echo "Groups:"
# Prints text or variable values.
        getent group developers webadmin
# Looks up records in configured system databases.
        echo
# Prints text or variable values.
        echo "=== Services Status ==="
# Prints text or variable values.
        systemctl is-active nginx ssh cron
# Views or controls systemd services and units.
        echo
# Prints text or variable values.
        echo "=== Network Information ==="
# Prints text or variable values.
        ip addr show | grep "inet " | head -3
# Displays or configures network interfaces and routes.
        echo
# Prints text or variable values.
        echo "=== Disk Usage ==="
# Prints text or variable values.
        df -h | head -5
# Shows filesystem space usage.
        echo
# Prints text or variable values.
        echo "=== Memory Usage ==="
# Prints text or variable values.
        free -h
# Displays memory and swap usage.
        echo
# Prints text or variable values.
        echo "=== Setup Complete ==="
# Prints text or variable values.

    log_info "Report generated: $REPORT_FILE"
# Runs the log_info command with the supplied arguments.
    cat "$REPORT_FILE"
# Displays or combines file contents.
}

main() {
    log_info "Starting Linux system setup..."
# Runs the log_info command with the supplied arguments.

    check_root
# Runs the check_root command with the supplied arguments.
    setup_users
# Runs the setup_users command with the supplied arguments.
    setup_project_directory
# Runs the setup_project_directory command with the supplied arguments.
    setup_web_server
# Runs the setup_web_server command with the supplied arguments.
    setup_monitoring
# Runs the setup_monitoring command with the supplied arguments.
    setup_backup
# Runs the setup_backup command with the supplied arguments.
    apply_security
# Runs the apply_security command with the supplied arguments.
    generate_report
# Runs the generate_report command with the supplied arguments.

    log_info "System setup completed successfully!"
# Runs the log_info command with the supplied arguments.
}

main "$@"
# Runs the main command with the supplied arguments.
#!/bin/bash

clear
# Clears the terminal display.
echo "=================================="
# Prints text or variable values.
echo "=================================="
# Prints text or variable values.
echo
# Prints text or variable values.

echo "=== SYSTEM INFORMATION ==="
# Prints text or variable values.
echo "Hostname: $(hostname)"
# Prints text or variable values.
echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)"
# Prints text or variable values.
echo "Kernel: $(uname -r)"
# Prints text or variable values.
echo "Uptime: $(uptime -p)"
# Prints text or variable values.
echo
# Prints text or variable values.

echo "=== RESOURCE USAGE ==="
# Prints text or variable values.
echo "CPU Usage:"
# Prints text or variable values.
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//'
# Displays live process and resource information.
echo
# Prints text or variable values.
echo "Memory Usage:"
# Prints text or variable values.
free -h | grep '^Mem:' | awk '{printf "Used: %s/%s (%.1f%%)\n", $3, $2, ($3/$2)*100}'
# Displays memory and swap usage.
echo
# Prints text or variable values.
echo "Disk Usage:"
# Prints text or variable values.
df -h / | tail -1 | awk '{printf "Used: %s/%s (%s)\n", $3, $2, $5}'
# Shows filesystem space usage.
echo
# Prints text or variable values.

echo "=== NETWORK ==="
# Prints text or variable values.
echo "IP Addresses:"
# Prints text or variable values.
ip addr show | grep "inet " | awk '{print $2}' | head -3
# Displays or configures network interfaces and routes.
echo
# Prints text or variable values.
echo "Active Connections:"
# Prints text or variable values.
ss -tuln | wc -l
# Displays socket and network-connection information.
echo
# Prints text or variable values.

echo "=== USER ACTIVITY ==="
# Prints text or variable values.
echo "Logged in users: $(who | wc -l)"
# Prints text or variable values.
who
# Displays users currently logged in.
echo
# Prints text or variable values.

echo "=== SERVICE STATUS ==="
# Prints text or variable values.
services=("ssh" "nginx" "cron")
# Assigns a value to the services variable.
for service in "${services[@]}"; do
    if systemctl is-active --quiet "$service"; then
        echo "$service: ✓ Running"
# Prints text or variable values.
    else
        echo "$service: ✗ Stopped"
# Prints text or variable values.
    fi
done
echo
# Prints text or variable values.

echo "=== RECENT SYSTEM EVENTS ==="
# Prints text or variable values.
echo "Last 5 logins:"
# Prints text or variable values.
last -n 5
# Displays recent login records.
echo
# Prints text or variable values.

echo "Dashboard updated: $(date)"
# Prints text or variable values.
#!/bin/bash

LOG_FILE="/var/log/maintenance.log"
# Assigns a value to the LOG_FILE variable.
BACKUP_DIR="/maintenance_backups"
# Assigns a value to the BACKUP_DIR variable.

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
# Prints text or variable values.
}

log "Starting system maintenance"
# Records or displays log information in the example script.
apt update && apt upgrade -y
# Installs, updates, or removes Debian-based packages.
log "System updates completed"
# Records or displays log information in the example script.

log "Cleaning temporary files"
# Records or displays log information in the example script.
find /tmp -type f -atime +7 -delete
# Searches for files and directories by criteria.
find /var/tmp -type f -atime +7 -delete
# Searches for files and directories by criteria.
log "Temporary file cleanup completed"
# Records or displays log information in the example script.

log "Rotating logs"
# Records or displays log information in the example script.
logrotate -f /etc/logrotate.conf
# Rotates, compresses, and manages log files.
log "Log rotation completed"
# Records or displays log information in the example script.

log "Running security scan"
# Records or displays log information in the example script.
find /home -perm -002 -type f > /tmp/world_writable_files.txt
# Searches for files and directories by criteria.
if [ -s /tmp/world_writable_files.txt ]; then
    log "WARNING: World-writable files found"
# Records or displays log information in the example script.
    cat /tmp/world_writable_files.txt >> "$LOG_FILE"
# Displays or combines file contents.
fi

log "Backing up configurations"
# Records or displays log information in the example script.
mkdir -p "$BACKUP_DIR"
# Creates directories.
tar -czf "$BACKUP_DIR/config_backup_$(date +%Y%m%d).tar.gz" /etc
# Creates or extracts archive files.
log "Configuration backup completed"
# Records or displays log information in the example script.

log "Performing system health check"
# Records or displays log information in the example script.
df -h | grep -E '(9[0-9]%|100%)' && log "WARNING: High disk usage detected"
# Shows filesystem space usage.
free | awk 'NR==2{printf "%.2f%%\n", $3*100/$2 }' | grep -E '(9[0-9]|100)' && log "WARNING: High memory usage"
# Displays memory and swap usage.

log "Maintenance completed"
# Records or displays log information in the example script.
#!/bin/bash

setup_user_environment() {
    local username="$1"
# Declares a variable local to a shell function.
    local fullname="$2"
# Declares a variable local to a shell function.

    if [ -z "$username" ]; then
        echo "Usage: setup_user_environment <username> [full_name]"
# Prints text or variable values.
        return 1
    fi

    if ! id "$username" &>/dev/null; then
        useradd -m -s /bin/bash -c "$fullname" "$username"
# Creates a user account.
        echo "User $username created"
# Prints text or variable values.
    fi

    sudo -u "$username" bash << EOF
# Runs the -u command with the supplied arguments.
cd /home/$username
# Changes the current directory.

mkdir -p {bin,scripts,projects,documents,downloads,tmp}
# Creates directories.

cat > .bashrc << 'BASHRC'
# Displays or combines file contents.
alias ll='ls -la'
alias la='ls -la'
alias l='ls -CF'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'

export EDITOR=nano
export HISTSIZE=10000
export HISTFILESIZE=20000

PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

if [ -d "\$HOME/bin" ]; then
    PATH="\$HOME/bin:\$PATH"
fi
BASHRC

cat > bin/backup-home.sh << 'BACKUP'
# Displays or combines file contents.
BACKUP_DIR="$HOME/backups"
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/home_backup_$(date +%Y%m%d_%H%M%S).tar.gz" \
    --exclude="$BACKUP_DIR" \
    --exclude=".cache" \
    --exclude="tmp" \
    "$HOME"
echo "Backup completed: $BACKUP_DIR/home_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
BACKUP

chmod +x bin/backup-home.sh
# Changes file or directory permissions.

mkdir -p projects/sample_project/{src,docs,tests}
# Creates directories.
echo "# Sample Project" > projects/sample_project/README.md
# Prints text or variable values.
echo "print('Hello, World!')" > projects/sample_project/src/hello.py
# Prints text or variable values.

cat > .vimrc << 'VIMRC'
# Displays or combines file contents.
syntax on
set number
set tabstop=4
set shiftwidth=4
set expandtab
VIMRC

echo "User environment setup completed for $username"
# Prints text or variable values.
EOF
# Runs the eof command with the supplied arguments.
}

if [ $# -eq 0 ]; then
    echo "Usage: $0 <username> [full_name]"
# Prints text or variable values.
    echo "Example: $0 john 'John Doe'"
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi

setup_user_environment "$1" "$2"
# Runs the setup_user_environment command with the supplied arguments.
cat > system_dashboard.sh << 'EOF'
# Displays or combines file contents.

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_header() {
    echo -e "${BLUE}$1${NC}"
}

print_success() {
    echo -e "${GREEN}$1${NC}"
}

print_warning() {
    echo -e "${YELLOW}$1${NC}"
}

print_error() {
    echo -e "${RED}$1${NC}"
}

get_memory_usage() {
    if command -v free >/dev/null 2>&1; then
        free | grep '^Mem:' | awk '{printf "%.1f", $3/$2 * 100}'
    else
        echo "N/A"
    fi
}

get_disk_usage() {
    df -h / 2>/dev/null | tail -1 | awk '{print $5}' | sed 's/%//' || echo "N/A"
}

get_cpu_usage() {
    if [ -f /proc/stat ]; then
        grep 'cpu ' /proc/stat | awk '{usage=($2+$4)*100/($2+$3+$4+$5)} END {printf "%.1f", usage}'
    else
        top -bn1 | grep "Cpu(s)" | awk '{print $2}' | sed 's/%us,//' || echo "N/A"
    fi
}

get_load_average() {
    if [ -f /proc/loadavg ]; then
        cat /proc/loadavg | cut -d' ' -f1-3
    else
        uptime | awk -F'load average:' '{print $2}' | sed 's/^[[:space:]]*//'
    fi
}

check_service() {
    local service="$1"
    if command -v systemctl >/dev/null 2>&1; then
        if systemctl is-active --quiet "$service" 2>/dev/null; then
            print_success "$service: ✓ Running"
        else
            print_error "$service: ✗ Stopped"
        fi
    else
        if pgrep "$service" >/dev/null 2>&1; then
            print_success "$service: ✓ Running"
        else
            print_error "$service: ✗ Stopped"
        fi
    fi
}

main() {
    clear
    echo "=================================="
    echo "    LINUX ADMINISTRATION DASHBOARD"
    echo "=================================="
    echo

    print_header "=== SYSTEM INFORMATION ==="
    echo "Hostname: $(hostname)"

    if [ -f /etc/os-release ]; then
        os_name=$(grep PRETTY_NAME /etc/os-release | cut -d'"' -f2)
        echo "OS: $os_name"
    elif [ -f /etc/redhat-release ]; then
        echo "OS: $(cat /etc/redhat-release)"
    else
        echo "OS: $(uname -s)"
    fi

    echo "Kernel: $(uname -r)"
    echo "Architecture: $(uname -m)"

    if command -v uptime >/dev/null 2>&1; then
        uptime_info=$(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}' | awk -F',' '{print $1}')
        echo "Uptime: $uptime_info"
    fi
    echo

    print_header "=== RESOURCE USAGE ==="

    cpu_usage=$(get_cpu_usage)
    echo "CPU Usage: ${cpu_usage}%"

    if command -v free >/dev/null 2>&1; then
        memory_info=$(free -h | grep '^Mem:')
        used=$(echo $memory_info | awk '{print $3}')
        total=$(echo $memory_info | awk '{print $2}')
        mem_percent=$(get_memory_usage)
        echo "Memory Usage: $used/$total (${mem_percent}%)"

        if (( $(echo "$mem_percent > 80" | bc -l 2>/dev/null || echo 0) )); then
            print_warning "⚠  High memory usage detected!"
        fi
    fi

    echo "Disk Usage:"
    df -h | grep -E '^/dev/' | head -5 | while read line; do
        filesystem=$(echo $line | awk '{print $1}')
        used=$(echo $line | awk '{print $3}')
        total=$(echo $line | awk '{print $2}')
        percent=$(echo $line | awk '{print $5}' | sed 's/%//')
        mountpoint=$(echo $line | awk '{print $6}')

        if [ "$percent" -gt 80 ]; then
            print_warning "  $mountpoint: $used/$total ($percent%) - High usage!"
        else
            echo "  $mountpoint: $used/$total ($percent%)"
        fi
    done

    load_avg=$(get_load_average)
    echo "Load Average: $load_avg"
    echo

    print_header "=== NETWORK ==="
    echo "IP Addresses:"

    if command -v ip >/dev/null 2>&1; then
        ip addr show | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | cut -d'/' -f1 | head -3 | while read ip; do
            echo "  $ip"
        done
    elif command -v ifconfig >/dev/null 2>&1; then
        ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -3 | while read ip; do
            echo "  $ip"
        done
    fi

    if command -v ss >/dev/null 2>&1; then
        active_connections=$(ss -tuln | wc -l)
        echo "Active Network Connections: $active_connections"
    elif command -v netstat >/dev/null 2>&1; then
        active_connections=$(netstat -tuln | wc -l)
        echo "Active Network Connections: $active_connections"
    fi
    echo

    print_header "=== USER ACTIVITY ==="
    logged_users=$(who | wc -l)
    echo "Logged in users: $logged_users"

    if [ "$logged_users" -gt 0 ]; then
        echo "Current sessions:"
        who | while read line; do
            echo "  $line"
        done
    fi
    echo

    print_header "=== SERVICE STATUS ==="
    services=("ssh" "sshd" "nginx" "apache2" "httpd" "mysql" "mariadb" "postgresql" "cron" "crond")

    for service in "${services[@]}"; do
        if command -v systemctl >/dev/null 2>&1; then
            if systemctl list-unit-files | grep -q "^$service"; then
                check_service "$service"
            fi
        else
            if which "$service" >/dev/null 2>&1 || [ -f "/etc/init.d/$service" ]; then
                check_service "$service"
            fi
        fi
    done
    echo

    print_header "=== RECENT SYSTEM EVENTS ==="

    echo "Last 5 logins:"
    if command -v last >/dev/null 2>&1; then
        last -n 5 | head -5
    else
        echo "  last command not available"
    fi
    echo

    if [ -r /var/log/syslog ]; then
        echo "Recent system messages:"
        tail -3 /var/log/syslog | while read line; do
            echo "  $line"
        done
    elif [ -r /var/log/messages ]; then
        echo "Recent system messages:"
        tail -3 /var/log/messages | while read line; do
            echo "  $line"
        done
    fi
    echo

    print_header "=== SECURITY SUMMARY ==="

    if [ -r /var/log/auth.log ]; then
        failed_logins=$(grep "Failed password" /var/log/auth.log | wc -l 2>/dev/null || echo 0)
        if [ "$failed_logins" -gt 0 ]; then
            print_warning "Failed login attempts: $failed_logins"
        else
            print_success "No recent failed login attempts"
        fi
    fi

    if command -v apt >/dev/null 2>&1; then
        updates=$(apt list --upgradable 2>/dev/null | wc -l)
        if [ "$updates" -gt 1 ]; then
            print_warning "Available updates: $((updates - 1))"
        else
            print_success "System is up to date"
        fi
    fi

    echo
    echo "Dashboard updated: $(date)"
    echo "Refresh with: $0"
}

check_dependencies() {
    missing_commands=()

    for cmd in awk grep sed cut; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            missing_commands+=("$cmd")
        fi
    done

    if [ ${#missing_commands[@]} -gt 0 ]; then
        echo "Warning: Missing commands: ${missing_commands[*]}"
        echo "Some features may not work correctly."
        echo
    fi
}

while getopts "hc" opt; do
    case $opt in
        h)
            echo "Usage: $0 [-h] [-c]"
            echo "  -h  Show this help"
            echo "  -c  Continuous monitoring (updates every 5 seconds)"
            exit 0
            ;;
        c)
            echo "Starting continuous monitoring (Ctrl+C to stop)..."
            while true; do
                main
                sleep 5
            done
            ;;
        \?)
            echo "Invalid option: -$OPTARG" >&2
            exit 1
            ;;
    esac
done

check_dependencies
main
EOF

chmod +x system_dashboard.sh
# Changes file or directory permissions.

echo "Testing system dashboard..."
# Prints text or variable values.
./system_dashboard.sh

echo
# Prints text or variable values.
echo "For continuous monitoring, run: ./system_dashboard.sh -c"
# Prints text or variable values.
cat > system_maintenance.sh << 'EOF'
# Displays or combines file contents.

LOG_FILE="/var/log/maintenance.log"
BACKUP_DIR="/opt/maintenance_backups"
MAX_LOG_SIZE="100M"
RETENTION_DAYS=30
DEBUG=false

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    case "$level" in
        "ERROR")   color="$RED" ;;
        "WARNING") color="$YELLOW" ;;
        "SUCCESS") color="$GREEN" ;;
        "INFO")    color="$BLUE" ;;
        *)         color="$NC" ;;
    esac

    echo "[$timestamp] [$level] $message" | sudo tee -a "$LOG_FILE"
    echo -e "${color}[$level]${NC} $message"
}

debug() {
    if [ "$DEBUG" = true ]; then
        log "DEBUG" "$*"
    fi
}

handle_error() {
    local exit_code=$?
    local line_number=$1
    log "ERROR" "Script failed at line $line_number with exit code $exit_code"
    exit $exit_code
}

trap 'handle_error $LINENO' ERR

check_root() {
    if [ "$EUID" -ne 0 ]; then
        log "ERROR" "This script must be run as root (use sudo)"
        exit 1
    fi
}

create_backup_dir() {
    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR"
        log "INFO" "Created backup directory: $BACKUP_DIR"
    fi
}

update_system() {
    log "INFO" "Starting system updates..."

    if command -v apt >/dev/null 2>&1; then
        apt update >/dev/null 2>&1
        local updates=$(apt list --upgradable 2>/dev/null | wc -l)

        if [ "$updates" -gt 1 ]; then
            log "INFO" "$((updates - 1)) packages available for update"
            apt upgrade -y >/dev/null 2>&1
            log "SUCCESS" "System packages updated successfully"
        else
            log "INFO" "No package updates available"
        fi

        apt autoremove -y >/dev/null 2>&1
        apt autoclean >/dev/null 2>&1

    elif command -v yum >/dev/null 2>&1; then
        yum update -y >/dev/null 2>&1
        yum clean all >/dev/null 2>&1
        log "SUCCESS" "System updated (YUM)"

    elif command -v dnf >/dev/null 2>&1; then
        dnf update -y >/dev/null 2>&1
        dnf clean all >/dev/null 2>&1
        log "SUCCESS" "System updated (DNF)"

    else
        log "WARNING" "No supported package manager found"
    fi
}

cleanup_temp_files() {
    log "INFO" "Cleaning temporary files..."

    local cleaned=0

    find /tmp -type f -atime +7 -delete 2>/dev/null && cleaned=$((cleaned + 1))
    find /var/tmp -type f -atime +7 -delete 2>/dev/null && cleaned=$((cleaned + 1))

    find /home -name ".cache" -type d -exec find {} -type f -atime +30 -delete \; 2>/dev/null

    find /var/log -name "*.log.*" -type f -mtime +$RETENTION_DAYS -delete 2>/dev/null

    if command -v apt >/dev/null 2>&1; then
        apt clean >/dev/null 2>&1
    fi

    log "SUCCESS" "Temporary file cleanup completed"
}

rotate_logs() {
    log "INFO" "Rotating logs..."

    if command -v logrotate >/dev/null 2>&1; then
        if [ -f /etc/logrotate.conf ]; then
            logrotate -f /etc/logrotate.conf >/dev/null 2>&1
            log "SUCCESS" "Log rotation completed using logrotate"
        else
            log "WARNING" "logrotate.conf not found"
        fi
    else
        for logfile in /var/log/syslog /var/log/messages /var/log/auth.log; do
            if [ -f "$logfile" ] && [ $(stat -c%s "$logfile" 2>/dev/null || echo 0) -gt 10485760 ]; then
                cp "$logfile" "${logfile}.old"
                > "$logfile"
                log "INFO" "Manually rotated $logfile"
            fi
        done
    fi
}

security_scan() {
    log "INFO" "Running security scan..."

    local security_issues=0

    local writable_files=$(find /home -type f -perm -002 2>/dev/null | wc -l)
    if [ "$writable_files" -gt 0 ]; then
        log "WARNING" "Found $writable_files world-writable files in /home"
        find /home -type f -perm -002 2>/dev/null | head -10 | while read file; do
            log "WARNING" "World-writable: $file"
        done
        security_issues=$((security_issues + 1))
    fi

    local suid_files=$(find /home /tmp -type f -perm -4000 2>/dev/null | wc -l)
    if [ "$suid_files" -gt 0 ]; then
        log "WARNING" "Found $suid_files SUID files in unusual locations"
        security_issues=$((security_issues + 1))
    fi

    if [ -f /var/log/auth.log ]; then
        local failed_logins=$(grep "Failed password" /var/log/auth.log | tail -100 | wc -l)
        if [ "$failed_logins" -gt 10 ]; then
            log "WARNING" "High number of failed login attempts: $failed_logins"
            security_issues=$((security_issues + 1))
        fi
    fi

    if [ "$security_issues" -eq 0 ]; then
        log "SUCCESS" "No security issues detected"
    else
        log "WARNING" "Security scan completed with $security_issues issue(s)"
    fi
}

backup_configurations() {
    log "INFO" "Backing up configurations..."

    local backup_name="config_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    local backup_path="$BACKUP_DIR/$backup_name"

    local backup_dirs=("/etc" "/var/spool/cron" "/root/.ssh")
    local existing_dirs=()

    for dir in "${backup_dirs[@]}"; do
        if [ -d "$dir" ]; then
            existing_dirs+=("$dir")
        fi
    done

    if [ ${#existing_dirs[@]} -gt 0 ]; then
        tar -czf "$backup_path" "${existing_dirs[@]}" 2>/dev/null

        if [ $? -eq 0 ]; then
            log "SUCCESS" "Configuration backup created: $backup_name"

            find "$BACKUP_DIR" -name "config_backup_*.tar.gz" -mtime +$RETENTION_DAYS -delete 2>/dev/null
            log "INFO" "Old backups cleaned up"
        else
            log "ERROR" "Failed to create configuration backup"
        fi
    else
        log "WARNING" "No configuration directories found to backup"
    fi
}

system_health_check() {
    log "INFO" "Performing system health check..."

    local health_issues=0

    df -h | grep -E '^/dev/' | while read line; do
        local usage=$(echo $line | awk '{print $5}' | sed 's/%//')
        local mount=$(echo $line | awk '{print $6}')

        if [ "$usage" -gt 90 ]; then
            log "WARNING" "High disk usage: $mount ($usage%)"
            health_issues=$((health_issues + 1))
        elif [ "$usage" -gt 80 ]; then
            log "INFO" "Moderate disk usage: $mount ($usage%)"
        fi
    done

    if command -v free >/dev/null 2>&1; then
        local mem_usage=$(free | grep '^Mem:' | awk '{printf "%.0f", $3/$2 * 100}')
        if [ "$mem_usage" -gt 90 ]; then
            log "WARNING" "High memory usage: $mem_usage%"
            health_issues=$((health_issues + 1))
        fi
    fi

    local load=$(uptime | awk -F'load average:' '{print $2}' | awk -F',' '{print $1}' | sed 's/^[[:space:]]*//')
    local cpu_cores=$(nproc 2>/dev/null || echo 1)

    if (( $(echo "$load > $cpu_cores" | bc -l 2>/dev/null || echo 0) )); then
        log "WARNING" "High system load: $load (cores: $cpu_cores)"
        health_issues=$((health_issues + 1))
    fi

    local zombies=$(ps aux | awk '$8 ~ /^Z/ { count++ } END { print count+0 }')
    if [ "$zombies" -gt 0 ]; then
        log "WARNING" "Found $zombies zombie processes"
        health_issues=$((health_issues + 1))
    fi

    if [ "$health_issues" -eq 0 ]; then
        log "SUCCESS" "System health check passed"
    else
        log "WARNING" "System health check found $health_issues issue(s)"
    fi
}

generate_report() {
    local report_file="$BACKUP_DIR/maintenance_report_$(date +%Y%m%d_%H%M%S).txt"

    cat > "$report_file" << EOF
System Maintenance Report
========================
Date: $(date)
Hostname: $(hostname)
User: $(whoami)
Script: $0

System Information:
- OS: $(cat /etc/os-release 2>/dev/null | grep PRETTY_NAME | cut -d'"' -f2 || uname -s)
- Kernel: $(uname -r)
- Uptime: $(uptime -p 2>/dev/null || uptime)

Maintenance Tasks Completed:
- System package updates
- Temporary file cleanup
- Log rotation
- Security scan
- Configuration backup
- System health check

Current System Status:
- Disk Usage: $(df -h / | tail -1 | awk '{print $5}')
- Memory Usage: $(free | grep '^Mem:' | awk '{printf "%.1f%%", $3/$2 * 100}' 2>/dev/null || echo "N/A")
- Load Average: $(uptime | awk -F'load average:' '{print $2}')

For detailed logs, see: $LOG_FILE
EOF

    log "INFO" "Maintenance report generated: $report_file"
# Records or displays log information in the example script.
}

main() {
    log "INFO" "Starting automated system maintenance"
# Records or displays log information in the example script.

    check_root
# Runs the check_root command with the supplied arguments.
    create_backup_dir
# Runs the create_backup_dir command with the supplied arguments.

    update_system
# Runs the update_system command with the supplied arguments.
    cleanup_temp_files
# Runs the cleanup_temp_files command with the supplied arguments.
    rotate_logs
# Runs the rotate_logs command with the supplied arguments.
    security_scan
# Runs the security_scan command with the supplied arguments.
    backup_configurations
# Runs the backup_configurations command with the supplied arguments.
    system_health_check
# Runs the system_health_check command with the supplied arguments.

    generate_report
# Runs the generate_report command with the supplied arguments.

    log "SUCCESS" "Automated maintenance completed successfully"
# Records or displays log information in the example script.
}

while getopts "hdst:" opt; do
    case $opt in
            echo "Usage: $0 [-h] [-d] [-s] [-t task]"
# Prints text or variable values.
            exit 0
# Ends the current shell or script.
            DEBUG=true
# Assigns a value to the DEBUG variable.
            log "INFO" "Debug mode enabled"
# Records or displays log information in the example script.
            check_root
# Runs the check_root command with the supplied arguments.
            security_scan
# Runs the security_scan command with the supplied arguments.
            exit 0
# Ends the current shell or script.
            check_root
# Runs the check_root command with the supplied arguments.
            case "$OPTARG" in
            esac
            exit 0
# Ends the current shell or script.
        \?)
            echo "Invalid option: -$OPTARG" >&2
# Prints text or variable values.
            exit 1
# Ends the current shell or script.
    esac
done

main
# Runs the main command with the supplied arguments.

chmod +x system_maintenance.sh
# Changes file or directory permissions.

cat > system_maintenance_test.sh << 'EOF'
# Displays or combines file contents.

LOG_FILE="./maintenance_test.log"
BACKUP_DIR="./maintenance_backups"

log() {
    local level="$1"
    shift
    local message="$*"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $message" | tee -a "$LOG_FILE"
}

mkdir -p "$BACKUP_DIR"

log "INFO" "Starting test maintenance run"

log "INFO" "Simulating system update check..."
log "SUCCESS" "No updates required (test mode)"

log "INFO" "Simulating temporary file cleanup..."
find /tmp -type f -name "test_*" -mtime +1 2>/dev/null | head -5 | while read file; do
    log "INFO" "Would clean: $file"
done
log "SUCCESS" "Cleanup simulation completed"

log "INFO" "Creating test configuration backup..."
backup_name="test_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
tar -czf "$BACKUP_DIR/$backup_name" /etc/hostname /etc/hosts 2>/dev/null
log "SUCCESS" "Test backup created: $backup_name"

log "INFO" "Running test health check..."
disk_usage=$(df -h / | tail -1 | awk '{print $5}' | sed 's/%//')
if [ "$disk_usage" -gt 80 ]; then
    log "WARNING" "Disk usage is high: $disk_usage%"
else
    log "SUCCESS" "Disk usage is acceptable: $disk_usage%"
fi

log "SUCCESS" "Test maintenance completed"
echo "Check $LOG_FILE for detailed log"
EOF

chmod +x system_maintenance_test.sh
# Changes file or directory permissions.

echo "Testing maintenance script (safe version)..."
# Prints text or variable values.
./system_maintenance_test.sh
cat > user_environment_setup.sh << 'EOF'
# Displays or combines file contents.

DEFAULT_SHELL="/bin/bash"
SKELETON_DIR="/etc/skel"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() {
    local level="$1"
    shift
    local message="$*"

    case "$level" in
        "ERROR")   color="$RED" ;;
        "SUCCESS") color="$GREEN" ;;
        "WARNING") color="$YELLOW" ;;
        "INFO")    color="$BLUE" ;;
        *)         color="$NC" ;;
    esac

    echo -e "${color}[$level]${NC} $message"
}

setup_user_environment() {
    local username="$1"
    local fullname="$2"
    local department="$3"

    if [ -z "$username" ]; then
        log "ERROR" "Username is required"
        return 1
    fi

    log "INFO" "Setting up environment for user: $username"

    if ! id "$username" &>/dev/null; then
        log "INFO" "Creating user account..."

        if [ -n "$fullname" ]; then
            sudo useradd -m -s "$DEFAULT_SHELL" -c "$fullname" "$username"
        else
            sudo useradd -m -s "$DEFAULT_SHELL" "$username"
        fi

        if [ $? -eq 0 ]; then
            log "SUCCESS" "User $username created successfully"
        else
            log "ERROR" "Failed to create user $username"
            return 1
        fi
    else
        log "INFO" "User $username already exists, updating environment"
    fi

    sudo -u "$username" bash << USEREOF
cd /home/$username

log() {
    echo "[INFO] \$*"
}

log "Creating directory structure..."
mkdir -p {bin,scripts,projects,documents,downloads,tmp,backup}
mkdir -p projects/{personal,work,learning}
mkdir -p documents/{templates,archive}

log "Setting up .bashrc..."
cat > .bashrc << 'BASHRC'

case $- in
    *i*) ;;
      *) return;;
esac

HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

shopt -s checkwinsize

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias h='history'
alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'
alias grep='grep --color=auto'
alias tree='tree -C'

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

alias df='df -h'
alias du='du -h'
alias free='free -h'
alias ps='ps aux'
alias psg='ps aux | grep'
alias ports='netstat -tuln'

if command -v git >/dev/null 2>&1; then
    alias gs='git status'
    alias ga='git add'
    alias gc='git commit'
    alias gp='git push'
    alias gl='git pull'
    alias gd='git diff'
    alias gb='git branch'
    alias gco='git checkout'
fi

export EDITOR=nano
export PAGER=less
export BROWSER=firefox

if [ "\$EUID" -eq 0 ]; then
    PS1='\[\033[01;31m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]# '
else
    PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
fi

if [ -d "\$HOME/bin" ]; then
    PATH="\$HOME/bin:\$PATH"
fi

if [ -f ~/.bashrc_local ]; then
    source ~/.bashrc_local
fi

echo "Welcome to \$(hostname), \$USER!"
echo "Today is \$(date +'%A, %B %d, %Y')"
if command -v fortune >/dev/null 2>&1; then
    echo
    fortune
fi
BASHRC

log "Setting up .bash_profile..."
cat > .bash_profile << 'PROFILE'

if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

export PATH="\$HOME/bin:\$PATH"
PROFILE

log "Creating utility scripts..."

cat > bin/backup-home.sh << 'BACKUP'

BACKUP_DIR="\$HOME/backup"
DATE=\$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="\$BACKUP_DIR/home_backup_\$DATE.tar.gz"

echo "Creating backup of home directory..."

mkdir -p "\$BACKUP_DIR"

tar -czf "\$BACKUP_FILE" \
    --exclude="\$BACKUP_DIR" \
    --exclude=".cache" \
    --exclude=".tmp" \
    --exclude="tmp" \
    --exclude="*.log" \
    "\$HOME" 2>/dev/null

if [ \$? -eq 0 ]; then
    echo "Backup completed successfully: \$BACKUP_FILE"
    ls -lh "\$BACKUP_FILE"

    find "\$BACKUP_DIR" -name "home_backup_*.tar.gz" -mtime +30 -delete
    echo "Old backups cleaned up"
else
    echo "Backup failed!"
    exit 1
fi
BACKUP

cat > bin/sysinfo.sh << 'SYSINFO'

echo "=== System Information ==="
echo "Hostname: \$(hostname)"
echo "Date: \$(date)"
echo "Uptime: \$(uptime -p 2>/dev/null || uptime)"
echo "Kernel: \$(uname -r)"
echo "Shell: \$SHELL"
echo
echo "=== Resource Usage ==="
echo "CPU Load: \$(uptime | awk -F'load average:' '{print \$2}')"
if command -v free >/dev/null 2>&1; then
    echo "Memory: \$(free -h | grep '^Mem:' | awk '{print \$3 "/" \$2}')"
fi
echo "Disk Usage: \$(df -h / | tail -1 | awk '{print \$5}')"
echo
echo "=== Network ==="
if command -v ip >/dev/null 2>&1; then
    ip addr show | grep "inet " | grep -v 127.0.0.1 | awk '{print "IP: " \$2}' | head -3
fi
SYSINFO

cat > bin/new-project.sh << 'PROJECT'

if [ -z "\$1" ]; then
    echo "Usage: \$0 <project-name>"
    exit 1
fi

PROJECT_NAME="\$1"
PROJECT_DIR="\$HOME/projects/\$PROJECT_NAME"

if [ -d "\$PROJECT_DIR" ]; then
    echo "Project \$PROJECT_NAME already exists!"
    exit 1
fi

echo "Creating project: \$PROJECT_NAME"

mkdir -p "\$PROJECT_DIR"/{src,docs,tests,config,scripts}

echo "# \$PROJECT_NAME" > "\$PROJECT_DIR/README.md"
echo "A description of the \$PROJECT_NAME project." >> "\$PROJECT_DIR/README.md"

echo "# Changelog for \$PROJECT_NAME" > "\$PROJECT_DIR/CHANGELOG.md"
echo "" >> "\$PROJECT_DIR/CHANGELOG.md"
echo "## [\$(date +%Y-%m-%d)] - Initial version" >> "\$PROJECT_DIR/CHANGELOG.md"
echo "- Project created" >> "\$PROJECT_DIR/CHANGELOG.md"

if command -v git >/dev/null 2>&1; then
    cat > "\$PROJECT_DIR/.gitignore" << GITIGNORE
*.tmp
*.temp
*.log

.DS_Store
Thumbs.db

*.swp
*.swo
*~

build/
dist/
*.o
*.so
GITIGNORE

    cd "\$PROJECT_DIR"
    git init
    git add .
    git commit -m "Initial project setup"
fi

echo "Project \$PROJECT_NAME created in \$PROJECT_DIR"
echo "Structure:"
tree "\$PROJECT_DIR" 2>/dev/null || find "\$PROJECT_DIR" -type d
PROJECT

chmod +x bin/*.sh

log "Setting up configuration files..."

cat > .vimrc << 'VIMRC'
" Basic vim configuration
syntax on
set number
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set showmatch
set hlsearch
set incsearch
set ignorecase
set smartcase
set ruler
set wildmenu
set scrolloff=3
colorscheme default
VIMRC

if command -v git >/dev/null 2>&1; then
    log "Setting up git configuration template..."
    cat > .gitconfig_template << 'GITCONFIG'
[user]
    name = Your Name
    email = your.email@example.com

[core]
    editor = nano
    autocrlf = input

[alias]
    st = status
    co = checkout
    br = branch
    ci = commit
    df = diff
    lg = log --oneline --graph --all

[push]
    default = simple

[pull]
    rebase = false
GITCONFIG
fi

log "Setting up SSH directory..."
mkdir -p .ssh
chmod 700 .ssh
touch .ssh/authorized_keys
chmod 600 .ssh/authorized_keys

log "Creating sample project..."
mkdir -p projects/sample_project/{src,docs,tests}
echo "# Sample Project" > projects/sample_project/README.md
echo "This is a sample project to demonstrate the directory structure." >> projects/sample_project/README.md

cat > projects/sample_project/src/hello.py << 'PYTHON'
"""
Sample Python script
"""

def main():
    print("Hello, World!")
    print("Welcome to your new development environment!")

if __name__ == "__main__":
    main()
PYTHON

chmod +x projects/sample_project/src/hello.py

log "Creating document templates..."
mkdir -p documents/templates

cat > documents/templates/meeting_notes.md << 'MEETING'

**Date:** [DATE]
**Time:** [TIME]
**Attendees:** [LIST ATTENDEES]

- [ ] Item 1
- [ ] Item 2
- [ ] Item 3


[Notes]

[Notes]

- [ ] [Action] - [Assigned to] - [Due date]

**Date:** [DATE]
**Time:** [TIME]
MEETING

cat > documents/templates/project_plan.md << 'PLAN'

[Brief description of the project]

- Objective 1
- Objective 2
- Objective 3

- **Phase 1:** [Description] - [Dates]
- **Phase 2:** [Description] - [Dates]
- **Phase 3:** [Description] - [Dates]

- Resource 1
- Resource 2
- Resource 3

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Risk 1 | High/Medium/Low | High/Medium/Low | Strategy |

- Criteria 1
- Criteria 2
- Criteria 3
PLAN

echo "User environment setup completed for $username"
echo "Directory structure:"
tree /home/$username 2>/dev/null || find /home/$username -type d | sort
USEREOF

    log "SUCCESS" "Environment setup completed for $username"

    sudo chown -R "$username:$username" "/home/$username"

    if [ -n "$department" ]; then
        case "$department" in
            "IT"|"Development")
                sudo usermod -aG sudo,adm "$username" 2>/dev/null
                log "INFO" "Added $username to IT groups"
                ;;
            "Marketing"|"Sales")
                sudo usermod -aG users "$username" 2>/dev/null
                log "INFO" "Added $username to business groups"
                ;;
        esac
    fi

    temp_password=$(openssl rand -base64 12 2>/dev/null || date +%s | sha256sum | base64 | head -c 12)
    echo "$username:$temp_password" | sudo chpasswd
    sudo chage -d 0 "$username"  # Force password change on first login

    log "SUCCESS" "User $username setup completed"
    log "INFO" "Temporary password: $temp_password"
    log "WARNING" "User must change password on first login"

    return 0
}

setup_multiple_users() {
    local user_file="$1"

    if [ ! -f "$user_file" ]; then
        log "ERROR" "User file not found: $user_file"
        return 1
    fi

    log "INFO" "Setting up users from file: $user_file"

    while IFS=',' read -r username fullname department email; do
        [[ "$username" =~ ^#.*$ ]] && continue
        [[ -z "$username" ]] && continue

        log "INFO" "Processing user: $username"
        setup_user_environment "$username" "$fullname" "$department"

        if [ -n "$email" ]; then
            log "INFO" "Email for $username: $email"
        fi

    done < "$user_file"
}

create_sample_user_file() {
    cat > users_sample.csv << 'CSV'
alice,Alice Johnson,IT,alice@company.com
bob,Bob Smith,Development,bob@company.com
charlie,Charlie Brown,Marketing,charlie@company.com
diana,Diana Prince,Sales,diana@company.com
CSV

    log "SUCCESS" "Sample user file created: users_sample.csv"
}

main() {
    case "$1" in
        "single")
            if [ -z "$2" ]; then
                log "ERROR" "Username required for single user setup"
                echo "Usage: $0 single <username> [fullname] [department]"
                exit 1
            fi
            setup_user_environment "$2" "$3" "$4"
            ;;
        "multiple")
            if [ -z "$2" ]; then
                log "ERROR" "User file required for multiple user setup"
                echo "Usage: $0 multiple <user_file>"
                exit 1
            fi
            setup_multiple_users "$2"
            ;;
        "sample")
            create_sample_user_file
            ;;
        *)
            echo "Usage: $0 {single|multiple|sample}"
            echo ""
            echo "Commands:"
            echo "  single <username> [fullname] [department]"
            echo "    Set up environment for a single user"
            echo ""
            echo "  multiple <user_file>"
            echo "    Set up environments for multiple users from CSV file"
            echo ""
            echo "  sample"
            echo "    Create a sample user CSV file"
            echo ""
            echo "Examples:"
            echo "  $0 single john \"John Doe\" \"IT\""
            echo "  $0 multiple users.csv"
            echo "  $0 sample"
            exit 1
            ;;
    esac
}

if [ "$EUID" -ne 0 ]; then
    log "ERROR" "This script must be run as root (use sudo)"
    exit 1
fi

main "$@"
EOF

chmod +x user_environment_setup.sh
# Changes file or directory permissions.

echo "Creating sample user setup..."
# Prints text or variable values.
./user_environment_setup.sh sample

echo "Sample user file created. To test:"
# Prints text or variable values.
echo "sudo ./user_environment_setup.sh single testuser \"Test User\" \"IT\""
# Prints text or variable values.

cat > test_environment_setup.sh << 'EOF'
# Displays or combines file contents.

echo "=== User Environment Setup Test ==="
echo "This script demonstrates the user environment setup process"
echo

echo "Creating directory structure for test user..."
mkdir -p test_user_home/{bin,scripts,projects,documents,downloads,tmp,backup}
mkdir -p test_user_home/projects/{personal,work,learning}

cat > test_user_home/.bashrc << 'BASHRC'
export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
export PATH="$HOME/bin:$PATH"
BASHRC

cat > test_user_home/bin/backup-home.sh << 'BACKUP'
echo "This would create a backup of the home directory"
BACKUP

chmod +x test_user_home/bin/backup-home.sh

echo "Test environment created in: test_user_home/"
echo "Directory structure:"
tree test_user_home/ 2>/dev/null || find test_user_home/ -type d | sort

echo
echo "Sample files created:"
ls -la test_user_home/
ls -la test_user_home/bin/

echo
echo "Test completed successfully!"
EOF

chmod +x test_environment_setup.sh
# Changes file or directory permissions.
./test_environment_setup.sh
cat > integration_test.sh << 'EOF'
# Displays or combines file contents.

echo "=== System Administration Labs Integration Test ==="

echo "1. Testing system dashboard..."
if [ -x system_dashboard.sh ]; then
    echo "✓ Dashboard script is executable"
    timeout 5s ./system_dashboard.sh >/dev/null 2>&1 && echo "✓ Dashboard runs successfully"
else
    echo "✗ Dashboard script not found or not executable"
fi

echo
echo "2. Testing maintenance script..."
if [ -x system_maintenance_test.sh ]; then
    echo "✓ Maintenance test script is executable"
    ./system_maintenance_test.sh >/dev/null 2>&1 && echo "✓ Maintenance script runs successfully"
else
    echo "✗ Maintenance test script not found"
fi

echo
echo "3. Testing user environment setup..."
if [ -x test_environment_setup.sh ]; then
    echo "✓ User environment test script is executable"
    ./test_environment_setup.sh >/dev/null 2>&1 && echo "✓ User environment setup runs successfully"
else
    echo "✗ User environment test script not found"
fi

echo
echo "4. Checking created files..."
files_to_check=(
    "system_dashboard.sh"
    "system_maintenance.sh"
    "system_maintenance_test.sh"
    "user_environment_setup.sh"
    "test_environment_setup.sh"
    "users_sample.csv"
)

for file in "${files_to_check[@]}"; do
    if [ -f "$file" ]; then
        echo "✓ $file exists"
    else
        echo "✗ $file missing"
    fi
done

echo
echo "5. Checking log files..."
if [ -f maintenance_test.log ]; then
    echo "✓ Maintenance log created"
    echo "  Log entries: $(wc -l < maintenance_test.log)"
else
    echo "✗ No maintenance log found"
fi

echo
echo "6. Checking backup directories..."
if [ -d maintenance_backups ]; then
    echo "✓ Maintenance backup directory exists"
    echo "  Backup files: $(ls maintenance_backups/ | wc -l)"
else
    echo "✗ No maintenance backup directory found"
fi

if [ -d test_user_home ]; then
    echo "✓ Test user home directory exists"
    echo "  Directory structure: $(find test_user_home -type d | wc -l) directories"
else
    echo "✗ No test user home directory found"
fi

echo
echo "=== Integration Test Summary ==="
echo "All system administration lab components have been tested."
echo "Check individual outputs above for detailed results."
EOF

chmod +x integration_test.sh
# Changes file or directory permissions.
./integration_test.sh

cat > cleanup_labs.sh << 'EOF'
# Displays or combines file contents.

echo "Cleaning up lab files..."

rm -rf test_user_home/
rm -rf maintenance_backups/
rm -f maintenance_test.log
rm -f users_sample.csv


echo "Cleanup completed."
echo "Main scripts preserved: system_dashboard.sh, system_maintenance.sh, user_environment_setup.sh"
EOF

chmod +x cleanup_labs.sh
# Changes file or directory permissions.

echo
# Prints text or variable values.
echo "=== Lab 11 Completed Successfully ==="
# Prints text or variable values.
echo
# Prints text or variable values.
echo "Created scripts:"
# Prints text or variable values.
echo "1. system_dashboard.sh - System monitoring dashboard"
# Prints text or variable values.
echo "2. system_maintenance.sh - Automated maintenance (requires sudo)"
# Prints text or variable values.
echo "3. system_maintenance_test.sh - Safe test version"
# Prints text or variable values.
echo "4. user_environment_setup.sh - User environment setup (requires sudo)"
# Prints text or variable values.
echo "5. test_environment_setup.sh - Safe test version"
# Prints text or variable values.
echo "6. integration_test.sh - Test all components"
# Prints text or variable values.
echo "7. cleanup_labs.sh - Clean up test files"
# Prints text or variable values.
echo
# Prints text or variable values.
echo "To run cleanup: ./cleanup_labs.sh"
# Prints text or variable values.
#!/bin/bash
chmod +x script.sh
# Changes file or directory permissions.
./script.sh
name="Alice"
# Assigns a value to the name variable.
echo $name
# Prints text or variable values.
echo "Hello, ${name}!"
# Prints text or variable values.

read name
# Reads input into shell variables.
read -p "Enter name: " name
# Reads input into shell variables.
echo "Script name: $0"
# Prints text or variable values.
echo "First argument: $1"
# Prints text or variable values.
echo "Total arguments: $#"
# Prints text or variable values.
if [[ condition ]]; then
elif [[ condition ]]; then
else
fi
if [[ $# -eq 0 ]]; then
    echo "No arguments given."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi

if [[ "$1" == "-v" ]]; then
    echo "Verbose mode"
# Prints text or variable values.
fi
case "$variable" in
esac
case "$1" in
esac
ls -lha /usr/share
# Lists directory contents and file details.
ls -li /etc
# Lists directory contents and file details.
ls -la /usr/share | tee details.txt | sort -k5 -n
# Lists directory contents and file details.
find /etc -type f -size 16c 2>/dev/null
# Searches for files and directories by criteria.
find ~ -maxdepth 1 -type f -name '[A-Z]*.txt'
# Searches for files and directories by criteria.
find /boot -type f -name '*.cfg' 2>/dev/null
# Searches for files and directories by criteria.
find /etc -inum 98765
# Searches for files and directories by criteria.
cp /etc/resolvconf/update.d/libc /tmp/
# Copies files or directories.
mv notes.txt ../
# Moves or renames files and directories.
cp documents/report.pdf backup/
# Copies files or directories.
ls /etc > etcfiles.txt
# Lists directory contents and file details.
echo "--- end of list ---" >> etcfiles.txt
# Prints text or variable values.
find /etc -type f 2> find_errors.txt
# Searches for files and directories by criteria.
ls -lS /var/log | head -n 11
# Lists directory contents and file details.
ls /usr/bin | wc -l
# Lists directory contents and file details.
find /etc -name "*.conf" 2>/dev/null | tee conf_files.txt | wc -l
# Searches for files and directories by criteria.
echo "$(ps -e --no-headers | wc -l)@$(basename $SHELL)@$(hostname)" >> ~/processinfo.txt
# Prints text or variable values.
echo "$USER:$(date +%Y-%m-%d):$(ls /etc | wc -l)" >> ~/sysinfo.txt
# Prints text or variable values.
cat newfiles.txt | xargs -I{} touch ~/{}
# Displays or combines file contents.
cat dirs_to_remove.txt | xargs rmdir
# Displays or combines file contents.
tail -n 3 /var/log/dpkg.log
# Displays the end of a file or input stream.
grep -m 1 -i "error" /var/log/dpkg.log
# Searches text for matching patterns.
grep -v "nologin" /etc/passwd
# Searches text for matching patterns.
cut -d':' -f1 /etc/passwd
# Extracts selected fields or character positions.
cut -d':' -f1,6 /etc/passwd
# Extracts selected fields or character positions.
grep "/bin/bash" /etc/passwd | cut -d':' -f6
# Searches text for matching patterns.
grep -v ':$' /etc/group | cut -d':' -f1
# Searches text for matching patterns.
tr 'a-z' 'A-Z' < names.txt > upper.txt
# Translates or deletes characters in text.
tr -d '\n' < sentence.txt | tr ' ' '_' > oneline.txt
# Translates or deletes characters in text.
tr -d ':' < data.txt
# Translates or deletes characters in text.
sort words.txt | uniq -c | sort -nr
# Sorts lines of text.
find /boot -type f 2>/dev/null | sed 's/.*\.//' | sort | uniq -c | sort -nr
# Searches for files and directories by criteria.
ls -ltr /tmp | tail -n +2
# Lists directory contents and file details.
ls -l /var/log | sort -k5 -rn
# Lists directory contents and file details.
comm -12 list_a.txt list_b.txt
# Compares two sorted files line by line.
comm -23 list_a.txt list_b.txt
# Compares two sorted files line by line.
wc -l /etc/passwd
# Counts lines, words, or bytes.
ps -e --no-headers | wc -l
# Displays process information.
find /var/log -type f 2>/dev/null | wc -l
# Searches for files and directories by criteria.
grep -i "error" /var/log/dpkg.log | wc -l
# Searches text for matching patterns.

grep -ci "error" /var/log/dpkg.log
# Searches text for matching patterns.
awk -F',' '{print "Column 3: (" NR ") " $3 "!"}' data.csv
# Selects and transforms text using patterns and fields.
awk -F':' '{print $1 " -> " $7}' /etc/passwd
# Selects and transforms text using patterns and fields.
ln -s /bin/bash ~/myShell
# Creates hard links or symbolic links.
ln /etc/hostname ~/backup.conf
# Creates hard links or symbolic links.
ls -li ~/backup.conf /etc/hostname
# Lists directory contents and file details.
chmod u=,g=r,o=rx examenscript.sh
# Changes file or directory permissions.
chmod u+x *.sh
# Changes file or directory permissions.
chmod u-w,o=r file.txt
# Changes file or directory permissions.
chmod 502 report.txt
# Changes file or directory permissions.
chmod 634 ~/executables/*
# Changes file or directory permissions.
find ~/project -type f -exec chmod 644 {} \;
# Searches for files and directories by criteria.
alias lsize='ls -lhS'
# Defines a shortcut for a command.
echo "alias mygrep='grep -i --color'" >> ~/.bashrc
# Prints text or variable values.

source ~/.bashrc
# Runs the source command with the supplied arguments.
#!/bin/bash
if [[ $# -gt 1 ]]; then
    echo "Error: too many arguments."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
elif [[ $# -eq 1 ]]; then
    echo "Hello, $1!"
# Prints text or variable values.
else
    echo "Hello, World!"
# Prints text or variable values.
fi
#!/bin/bash
if [[ $# -eq 0 ]]; then
    echo "Error: no argument provided."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
elif [[ $# -gt 1 ]]; then
    echo "Error: too many arguments."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi
echo "Argument received: $1"
# Prints text or variable values.
#!/bin/bash
if [[ $# -ne 1 ]]; then
    echo "Error: exactly one argument required."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi
case "$1" in
esac
#!/bin/bash
LOGFILE="/home/$USER/studylog.txt"
# Assigns a value to the LOGFILE variable.

if [[ $# -eq 0 ]]; then
    read -p "Name: " naam
# Reads input into shell variables.
    read -p "Time slot (e.g. 14:00-16:00): " tijdslot
# Reads input into shell variables.
    read -p "Date (YYYY-MM-DD): " datum
# Reads input into shell variables.
    timestamp=$(date "+%Y-%m-%d %H:%M")
# Stores the command output in the timestamp variable.
    echo "${naam}#${tijdslot}#${datum}#${timestamp}" >> "$LOGFILE"
# Prints text or variable values.

elif [[ "$1" == "-l" && $# -eq 1 ]]; then
    read -p "How many recent entries to show? " aantal
# Reads input into shell variables.
    tail -n "$aantal" "$LOGFILE"
# Displays the end of a file or input stream.

elif [[ "$1" == "-d" && $# -eq 1 ]]; then
    > "$LOGFILE"
    echo "Log file cleared."
# Prints text or variable values.

elif [[ $# -gt 1 ]]; then
    echo "Error: Incorrect usage. No arguments provided or too many arguments."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.

else
    echo "Invalid option! Use -l to view recent entries or -d to clear the log file."
# Prints text or variable values.
    exit 1
# Ends the current shell or script.
fi
