


























# === TRIAL EXAM - COMMANDS ===
1.  ls *.log                                                                 # Globbing: fichiers .log dans ~/exam
2.  find . -type f -mtime -7                                                 # find: fichiers reguliers modifies < 7 jours
3.  echo "Logged in as $USER, home is $HOME"                                 # Variables: afficher user et home
4.  grep -c 404 access.log                                                   # grep: compter lignes contenant 404
5.  tail -n 3 access.log > last3.txt                                         # Redirection: 3 dernieres lignes -> last3.txt
6.  alias logs='cat access.log'                                              # Alias: logs affiche access.log
7.  mkdir archive && echo "archive ready"                                    # Operators: creer archive && afficher si succes
8.  tar -czf logs.tar.gz *.log                                               # tar: archive gzip logs.tar.gz des .log
9.  ln -s access.log current.log                                             # Links: lien symbolique current.log -> access.log
10. tail -n +2 servers.csv | cut -d ',' -f3 | sort -u                        # cut+sort: villes uniques triees (sans header)
11. awk '{print $9}' access.log | sort | uniq -c | sort -rn                  # Pipeline: compter status codes (champ 9) desc
12. tail -n +2 servers.csv | sort -t ',' -k4,4nr | head -n 3                 # sort+head: top 3 serveurs par RAM (champ 4)
13. sed 's/Gent/Ghent/g' servers.csv                                         # sed: remplacer Gent par Ghent (sans modifier)
14. chmod 750 scripts/backup.sh                                              # chmod: owner rwx, group rx, others ---

# === SCRIPT: ~/exam/examscript.sh (chmod +x ~/exam/examscript.sh) ===
#!/bin/bash
LOG="$HOME/exam/visitors.log"                                                # Path avec $HOME (marche depuis tout dossier)

if [ "$#" -gt 1 ]; then                                                      # Erreur si > 1 argument
    echo "Error: use at most one option (-s or -c)."
    exit 1
fi

case "$1" in
    "")                                                                      # Sans option: demander name, company, host + append date
        read -p "Visitor name: " name
        read -p "Company: " company
        read -p "Host: " host
        echo "$name;$company;$host;$(date +%Y-%m-%d)" >> "$LOG"              # Format: name;company;host;YYYY-MM-DD (sans espaces)
        ;;
    -s)                                                                      # -s: demander host et afficher ses lignes
        read -p "Host name: " host
        grep ";$host;" "$LOG"
        ;;
    -c)                                                                      # -c: vider le log + message de confirmation
        > "$LOG"
        echo "Log cleared."
        ;;
    *)                                                                       # Option inconnue: message exact
        echo "Invalid option. Use -s to search or -c to clear."
        exit 1
        ;;
esac
