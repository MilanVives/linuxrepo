# Réponses à l’examen Linux

Ne pas oublier la commande "env" pour afficher les variables d'environnements.

```text
# Introduction to Linux - trial exam 2026-2027 - your answers
# Write ONE command after each number, on the same line. Example:
#   3. ls -l /etc
# Lines starting with # are ignored. Do not remove the numbers.
# Your script goes in ~/exam/examscript.sh

1. ls *.log
2. find . -type f -mtime -7
3. echo "Logged in as $USER, home is $HOME"
4. grep -c "404" access.log
5. tail -n 3 access.log > last3.txt
6. alias logs='cat access.log'
7. mkdir archive && echo "archive ready"
8. tar -czf logs.tar.gz *.log
9. ln -s access.log current.log
10. cut -d, -f3 servers.csv | sort -u
11. cut -d' ' -f9 access.log | sort | uniq -c | sort -nr
12. sort -t, -k4 -nr servers.csv | head -n 3
13. sed 's/Gent/Ghent/g' servers.csv
14. chmod 750 scripts/backup.sh
```

## Détail des questions et résultats

### 1. Lister les fichiers `.log`

```bash
ls *.log
```

```text
access.log
```

### 2. Trouver les fichiers modifiés depuis moins de sept jours

```bash
find . -type f -mtime -7
```

```text
./servers.csv
./access.log
./exam.txt
./examscript.sh
```

### 3. Afficher l’utilisateur et son répertoire personnel

```bash
echo "Logged in as $USER, home is $HOME"
```

```text
Logged in as , home is /home/user
```

### 4. Compter les occurrences de `404`

```bash
grep -c "404" access.log
```

```text
4
```

### 5. Enregistrer les trois dernières lignes du journal

```bash
tail -n 3 access.log > last3.txt
```

```text
10.0.0.19 - - [01/Dec/2026:09:10:59 +0100] "GET /.env HTTP/1.1" 404 162
10.0.0.12 - - [01/Dec/2026:09:12:33 +0100] "GET /index.html HTTP/1.1" 200 5120
10.0.0.19 - - [01/Dec/2026:09:13:20 +0100] "GET /backup.zip HTTP/1.1" 404 162
```

### 6. Définir un alias pour afficher le journal

```bash
alias logs='cat access.log'
```

### 7. Créer le répertoire `archive`

```bash
mkdir archive && echo "archive ready"
```

```text
archive ready
```

### 8. Créer une archive gzip des fichiers `.log`

```bash
tar -czf logs.tar.gz *.log
```

```text
access.log
```

### 9. Créer un lien symbolique

```bash
ln -s access.log current.log
```

```text
lrwxrwxrwx. ... current.log -> access.log
```

### 10. Afficher les villes sans doublons

```bash
cut -d, -f3 servers.csv | sort -u
```

```text
Brugge
Gent
Kortrijk
Oostende
```

### 11. Compter les codes de statut

```bash
cut -d' ' -f9 access.log | sort | uniq -c | sort -nr
```

```text
      7 200
      4 404
      2 500
      1 301
```

### 12. Afficher les trois serveurs avec la plus grande valeur du quatrième champ

```bash
sort -t, -k4 -nr servers.csv | head -n 3
```

```text
backup01,backup,Kortrijk,128
db01,database,Kortrijk,64
db02,database,Gent,32
```

### 13. Remplacer `Gent` par `Ghent` dans l’affichage

```bash
sed 's/Gent/Ghent/g' servers.csv
```

```text
web01,web,Ghent,16
web02,web,Brugge,8
db01,database,Kortrijk,64
db02,database,Ghent,32
mail01,mail,Brugge,4
backup01,backup,Kortrijk,128
dns01,dns,Ghent,2
proxy01,proxy,Oostende,12
```

### 14. Donner le mode 750 au script de sauvegarde

```bash
chmod 750 scripts/backup.sh
```

## Script `~/exam/examscript.sh`

```bash
#!/bin/bash

LOG_FILE="$HOME/visitors.log"

if [ $# -gt 1 ]; then
    echo "Error: use at most one option (-s or -c)."
    exit 1
fi

case "$1" in
    -s)
        read -p "Host: " host
        if [ -f "$LOG_FILE" ]; then
            grep "^[^;]*;[^;]*;$host;" "$LOG_FILE"
        fi
        ;;
    -c)
        > "$LOG_FILE"
        echo "Log cleared."
        ;;
    "")
        read -p "Visitor's name: " name
        read -p "Visitor's company: " company
        read -p "Host: " host
        echo "$name;$company;$host;$(date '+\%Y-\%m-\%d')" >> "$LOG_FILE"
        ;;
    *)
        echo "Invalid option. Use -s to search or -c to clear."
        exit 1
        ;;
esac
```

```bash
chmod +x ~/exam/examscript.sh
```

