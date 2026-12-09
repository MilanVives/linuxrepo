









Trial exam
1. ls *.log
2. find . -type f -mtime -7
3. echo "Logged in as $USER, home is $HOME"
4. grep -c 404 access.log
5. tail -n 3 access.log > last3.txt
6. alias logs='cat access.log'
7. mkdir archive && echo "archive ready"
8. tar -czf logs.tar.gz *.log
9. ln -s access.log current.log
10. cut -d ',' -f 3 servers.csv | sort -u
11. awk '{print $9}' access.log | sort | uniq -c | sort -rn
12. (head -n 1 servers.csv; tail -n +2 servers.csv | sort -t ',' -k4,4nr | head -n 3)
13. sed 's/Gent/Ghent/g' servers.csv
14. chmod 750 scripts/backup.sh
r1168128@ubuntu:~/exam$ cat examscript.sh
#!/bin/bash

LOG="$HOME/exam/visitors.log"

if [ "$#" -gt 1 ]; then
    echo "Error: use at most one option (-s or -c)."
    exit 1
fi

case "$1" in
    "")
        read -p "Visitor name: " name
        read -p "Company: " company
        read -p "Host: " host

        echo "$name;$company;$host;$(date +%Y-%m-%d)" >> "$LOG"
        ;;
    -s)
        read -p "Host name: " host
        grep ";$host;" "$LOG"
        ;;
    -c)
        > "$LOG"
        echo "Log cleared."
        ;;
    *)
        echo "Invalid option. Use -s to search or -c to clear."
        exit 1
        ;;
esac
