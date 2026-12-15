# Fiche de révision — Introduction to Linux

> Basée sur le *trial exam 2026-2027*, le Linux Exam Cockpit et les labs 08 à 10.
> Règle d'or de l'examen : **une seule ligne de commande par question**, lancée depuis `~/exam`, sans options en trop.

---

## Sommaire

1. [Anatomie d'une commande & aide](#1-anatomie-dune-commande--aide)
2. [Navigation & chemins](#2-navigation--chemins)
3. [Globbing (jokers)](#3-globbing-jokers)
4. [find](#4-find)
5. [Fichiers & dossiers](#5-fichiers--dossiers)
6. [grep & expressions régulières](#6-grep--expressions-régulières)
7. [cut, tr, sed, awk](#7-cut-tr-sed-awk)
8. [sort, uniq, wc, head, tail](#8-sort-uniq-wc-head-tail)
9. [Pipelines : la méthode](#9-pipelines--la-méthode)
10. [Redirections & opérateurs](#10-redirections--opérateurs)
11. [Variables, guillemets, alias](#11-variables-guillemets-alias)
12. [Liens & inodes](#12-liens--inodes)
13. [Archives : tar, gzip, zip](#13-archives--tar-gzip-zip)
14. [Permissions](#14-permissions)
15. [Utilisateurs & fichiers système](#15-utilisateurs--fichiers-système)
16. [Processus & ressources](#16-processus--ressources)
17. [Scripts Bash](#17-scripts-bash)
18. [Pièges classiques](#18-pièges-classiques)

---

## 1. Anatomie d'une commande & aide

$$
\underbrace{\texttt{grep}}_{\text{commande}}\ \underbrace{\texttt{-c}}_{\text{option}}\ \underbrace{\texttt{404}}_{\text{motif}}\ \underbrace{\texttt{access.log}}_{\text{fichier}}
$$

- Options courtes combinables : `ls -l -a` $\equiv$ `ls -la`.
- Options longues : `--help`, `--all`.
- Linux est **sensible à la casse** : `File.txt` $\neq$ `file.txt`.

| Besoin | Commande |
| --- | --- |
| Manuel complet | `man find` (chercher : `/mot`, suivant : `n`, quitter : `q`) |
| Aide courte | `tar --help` |
| Chercher une option dans le manuel | `man find \| grep -C 3 modified` |
| Description en une ligne | `whatis ls` |

> ⚠ `grep -c` = **compter**, `grep -C 3` = 3 lignes de **contexte**.

### Typical exam questions

| Question | Answer |
| --- | --- |
| Show the manual page of find. | `man find` |
| Show the short help of tar. | `tar --help` |
| Search the manual of find for "modified", with 3 lines of context. | `man find \| grep -C 3 modified` |
| Give a one-line description of ls. | `whatis ls` |

---

## 2. Navigation & chemins

| Symbole | Sens |
| --- | --- |
| `/` | racine |
| `~` ou `$HOME` | dossier personnel |
| `.` | dossier courant |
| `..` | dossier parent |
| `cd -` | dossier précédent |

- **Absolu** : commence par `/` → `/home/r1168259/exam/access.log`
- **Relatif** : part du dossier courant → `exam/access.log`, `../lab10`

| Commande | Effet |
| --- | --- |
| `pwd` | où suis-je ? |
| `ls -l` | liste détaillée |
| `ls -a` | inclut les fichiers cachés (`.xxx`) |
| `ls -lh` | tailles lisibles (K, M, G) |
| `ls -lt` | tri par date |
| `ls -li` | numéros d'inode |
| `ls -d` | le dossier lui-même, pas son contenu |
| `ls -R` | récursif |

### Typical exam questions

| Question | Answer |
| --- | --- |
| Print the current working directory. | `pwd` |
| Show a long listing, including hidden files. | `ls -la` |
| List the files sorted by modification time. | `ls -lt` |
| Show a long listing with human-readable sizes. | `ls -lh` |
| Show a long listing including inode numbers of all .txt files. | `ls -li *.txt` |
| Go back to your home directory. | `cd ~` |

---

## 3. Globbing (jokers)

Le **shell** remplace le motif par les noms de fichiers *avant* de lancer la commande.

| Joker | Correspond à | Exemple |
| --- | --- | --- |
| `*` | $0$ à $n$ caractères | `ls *.log` |
| `?` | exactement $1$ caractère | `ls ?a*` (2ᵉ lettre = a) |
| `[0-9]` | $1$ caractère de la plage | `ls file[0-9].txt` |
| `[!0-9]` | $1$ caractère **hors** de la plage | `ls [!0-9]*` |
| `{a,b}` | chaque alternative | `ls *.{jpg,png}` |
| `.*` | fichiers cachés | `ls -d .*t` |

$$
\texttt{file[0-9].txt} \;\Rightarrow\; \texttt{file1.txt} \checkmark \quad \texttt{file10.txt} \times
$$

> Mets le motif entre guillemets quand c'est **la commande** qui doit le lire (`find -name '*.log'`), sinon le shell l'étend trop tôt.

### Typical exam questions

| Question | Answer |
| --- | --- |
| List all files in ~/exam whose name ends in .log. | `ls *.log` |
| List all files whose second letter is "a". | `ls ?a*` |
| List the .txt files whose name is "file" followed by ONE digit. | `ls file[0-9].txt` |
| List all files ending in .jpg or .png. | `ls *.{jpg,png}` |
| List all files with 2024 anywhere in their name. | `ls *2024*` |
| Show only the hidden files ending with "t". | `ls -d .*t` |
| List all files that do not start with a digit. | `ls [!0-9]*` |

---

## 4. find

Syntaxe : `find <où> <critères> <action>`

| Critère | Sens |
| --- | --- |
| `-name '*.sh'` / `-iname` | par nom / sans casse |
| `-type f` / `-type d` | fichier régulier / dossier |
| `-mtime -7` | modifié il y a **moins** de 7 jours |
| `-mtime +7` | modifié il y a **plus** de 7 jours |
| `-size +10M` | plus de 10 Mio |
| `-perm 777` | droits exactement 777 |
| `-maxdepth 1` | pas de sous-dossiers |
| `-samefile f` / `-inum N` | hard links d'un fichier |

$$
\texttt{-mtime -7} \iff \text{âge} < 7 \text{ jours} \qquad \texttt{-mtime +7} \iff \text{âge} > 7 \text{ jours}
$$

| Action | Exemple |
| --- | --- |
| supprimer | `find . -name '*.tmp' -delete` |
| exécuter | `find . -name '*.sh' -exec chmod u+x {} \;` |
| masquer les erreurs | `find / -name '*.sh' 2>/dev/null` |

> Dans `-exec`, `{}` = le fichier trouvé et `\;` termine la commande (espace avant `\;`).

### Typical exam questions

| Question | Answer |
| --- | --- |
| Find all regular files (including subdirectories) modified less than 7 days ago. | `find . -type f -mtime -7` |
| Find all .sh files from the root directory without displaying errors. | `find / -name '*.sh' 2>/dev/null` |
| Find all files larger than 10 MB. | `find . -size +10M` |
| Find all files with permissions 777. | `find . -perm 777` |
| Find the .log files in the current directory only (no subdirectories). | `find . -maxdepth 1 -name '*.log'` |
| Find all .tmp files and delete them. | `find . -name '*.tmp' -delete` |
| Find all .odf files in /data and copy them to /backup/. | `find /data -name '*.odf' -exec cp {} /backup/ \;` |

---

## 5. Fichiers & dossiers

| Commande | Effet |
| --- | --- |
| `touch f` | crée un fichier vide |
| `mkdir -p a/b/c` | crée l'arborescence |
| `mkdir -m 700 d` | crée avec des droits |
| `cp a b` / `cp -r d1 d2` | copie fichier / dossier |
| `mv a b` | déplace ou renomme |
| `rm f` / `rm -r d` / `rm -i f` | supprime (définitif !) |
| `rmdir d` | supprime un dossier **vide** |
| `cat f` / `less f` | affiche |
| `head -n 5 f` / `tail -n 3 f` | début / fin |
| `tail -n +2 f` | à partir de la ligne 2 (saute l'en-tête) |
| `tail -f f` | suit un log en direct |
| `file f` | vrai type du fichier |
| `stat f` / `stat -c %a f` | métadonnées / droits en octal |

### Typical exam questions

| Question | Answer |
| --- | --- |
| Create the directories a/b/c in one command. | `mkdir -p a/b/c` |
| Copy the directory project to backup. | `cp -r project backup` |
| Show the first 5 lines of data.txt. | `head -n 5 data.txt` |
| Show the last 3 lines of access.log. | `tail -n 3 access.log` |
| Show servers.csv without its header line. | `tail -n +2 servers.csv` |
| Follow access.log live while it grows. | `tail -f access.log` |
| Show the octal permissions of your home directory. | `stat -c %a ~` |

---

## 6. grep & expressions régulières

| Option | Effet | Exemple |
| --- | --- | --- |
| — | lignes qui contiennent | `grep ERROR sample.log` |
| `-c` | compte les lignes | `grep -c 404 access.log` |
| `-v` | lignes qui ne contiennent **pas** | `grep -v INFO sample.log` |
| `-i` | ignore la casse | `grep -i error f` |
| `-n` | numéros de ligne | `grep -n WARNING f` |
| `-w` | mot entier | `grep -w ERROR f` |
| `-r` | récursif | `grep -r motif dossier` |
| `-E` | regex étendue (OU) | `grep -E 'ERROR\|WARN' f` |

| Regex | Sens |
| --- | --- |
| `^abc` | ligne qui **commence** par abc |
| `abc$` | ligne qui **finit** par abc |
| `.` | n'importe quel caractère |
| `[0-9]` | un chiffre |
| `A\|B` (avec `-E`) | A ou B |

> `grep -c motif f` est plus court que `grep motif f | wc -l` : préfère-le à l'examen.

### Typical exam questions

| Question | Answer |
| --- | --- |
| Show all lines of sample.log that contain ERROR. | `grep ERROR sample.log` |
| Count how many lines of access.log contain 404. | `grep -c 404 access.log` |
| Show the lines of sample.log that do NOT contain INFO. | `grep -v INFO sample.log` |
| Find WARNING in sample.log and show the line numbers too. | `grep -n WARNING sample.log` |
| Show the lines of sample.log that START with '2024-01-15 10:3'. | `grep '^2024-01-15 10:3' sample.log` |
| Show the lines that contain ERROR or WARNING. | `grep -E 'ERROR\|WARNING' sample.log` |
| Search "error" in sample.log, ignoring upper/lower case. | `grep -i error sample.log` |

---

## 7. cut, tr, sed, awk

### cut — colonnes

| Commande | Effet |
| --- | --- |
| `cut -d',' -f1 f.csv` | colonne 1 |
| `cut -d',' -f1,3 f.csv` | colonnes 1 et 3 |
| `cut -d' ' -f9 access.log` | champ 9 (séparateur espace) |
| `cut -c1-5 f` | caractères 1 à 5 |

### tr — caractères (lit **uniquement** stdin)

| Commande | Effet |
| --- | --- |
| `tr 'a-z' 'A-Z' < f` | majuscules |
| `tr -d ',' < f` | supprime les virgules |
| `tr -s ' ' < f` | compresse les espaces |
| `tr ' ' '\n' < f` | un mot par ligne |

### sed — remplacer / supprimer (fichier inchangé sans `-i`)

| Commande | Effet |
| --- | --- |
| `sed 's/Gent/Ghent/' f` | 1ʳᵉ occurrence par ligne |
| `sed 's/Gent/Ghent/g' f` | toutes les occurrences |
| `sed '/Linux/d' f` | supprime les lignes contenant Linux |
| `sed -n '2,5p' f` | affiche les lignes 2 à 5 |
| `sed -i 's/a/b/g' f` | modifie le fichier lui-même |

### awk — colonnes avec conditions

| Commande | Effet |
| --- | --- |
| `awk '{print $9}' access.log` | champ 9 (espaces multiples OK) |
| `awk -F':' '{print $1}' /etc/passwd` | usernames |
| `awk -F':' '$3 >= 1000 {print $1}' /etc/passwd` | users avec UID $\geq 1000$ |
| `awk '{print $NF}' f` | dernière colonne |
| `awk -F',' '$4 > 32' servers.csv` | lignes où RAM $> 32$ |

> `$1` = 1ʳᵉ colonne, `$NF` = dernière, `NR` = numéro de ligne.

### Typical exam questions

| Question | Answer |
| --- | --- |
| Show only the first column (Name) of employees.csv. | `cut -d',' -f1 employees.csv` |
| Show the columns Name and Department (fields 1 and 2). | `cut -d',' -f1,2 employees.csv` |
| Show employees.csv with all lowercase letters turned into uppercase. | `tr 'a-z' 'A-Z' < employees.csv` |
| Show employees.csv with all commas deleted. | `tr -d ',' < employees.csv` |
| Replace World with Universe in data.txt (output to the screen). | `sed 's/World/Universe/g' data.txt` |
| Delete the lines containing Linux from data.txt (output to the screen). | `sed '/Linux/d' data.txt` |
| Show servers.csv with every Gent replaced by Ghent (file unchanged). | `sed 's/Gent/Ghent/g' servers.csv` |
| Show the usernames with a UID of 1000 or more. | `awk -F':' '$3 >= 1000 {print $1}' /etc/passwd` |
| Show only the last column of each line of data.txt. | `awk '{print $NF}' data.txt` |

---

## 8. sort, uniq, wc, head, tail

| Commande | Effet |
| --- | --- |
| `sort f` | tri alphabétique |
| `sort -r` | inverse |
| `sort -n` | numérique ($2 < 10$) |
| `sort -u` | trie + supprime doublons |
| `sort -t',' -k4 -nr f.csv` | colonne 4, numérique, décroissant |
| `uniq` | supprime les doublons **adjacents** |
| `uniq -c` | compte les répétitions |
| `wc -l` / `-w` / `-c` | lignes / mots / octets |

$$
\texttt{uniq} \text{ ne voit que les doublons voisins} \;\Rightarrow\; \texttt{sort} \text{ toujours avant } \texttt{uniq}
$$

Pourquoi `sort -n` ? Le tri alphabétique compare caractère par caractère :

$$
\text{alphabétique : } 128 < 16 < 8 \qquad \text{numérique : } 8 < 16 < 128
$$

### Typical exam questions

| Question | Answer |
| --- | --- |
| Sort the words in words.txt alphabetically. | `sort words.txt` |
| Show every word of words.txt only once, using sort and uniq. | `sort words.txt \| uniq` |
| Count how often every word occurs in words.txt. | `sort words.txt \| uniq -c` |
| Count the lines of employees.csv with wc. | `wc -l employees.csv` |
| Count the lines of each .txt file in your home directory. | `wc -l ~/*.txt` |
| Sort servers.csv numerically on field 4, largest first. | `sort -t',' -k4 -nr servers.csv` |

---

## 9. Pipelines : la méthode

Construis toujours **une étape à la fois** et teste après chaque `|` :

$$
\underbrace{\text{source}}_{\texttt{cat, tail -n +2}} \to \underbrace{\text{filtrer}}_{\texttt{grep}} \to \underbrace{\text{colonne}}_{\texttt{cut, awk}} \to \underbrace{\text{transformer}}_{\texttt{tr, sed}} \to \underbrace{\text{trier/compter}}_{\texttt{sort, uniq, head}}
$$

| Recette | Commande |
| --- | --- |
| Valeurs uniques d'une colonne CSV | `tail -n +2 f.csv \| cut -d',' -f3 \| sort -u` |
| Fréquences, plus fréquent d'abord | `cut -d' ' -f9 access.log \| sort \| uniq -c \| sort -nr` |
| Top 3 sur une colonne numérique | `sort -t',' -k4 -nr servers.csv \| head -n 3` |
| Exactement la 2ᵉ ligne | `... \| head -n 2 \| tail -n 1` |
| Mots les plus fréquents | `sort words.txt \| uniq -c \| sort -nr` |

> Si le CSV a une ligne d'en-tête (`name,role,city,ram`), vérifie avec `head -n 3 f.csv` et saute-la avec `tail -n +2` quand elle gêne le résultat.

### Typical exam questions

| Question | Answer |
| --- | --- |
| servers.csv has the fields name,role,city,ram. Show every city only once, sorted alphabetically. | `tail -n +2 servers.csv \| cut -d',' -f3 \| sort -u` |
| The status code is field 9 of access.log. Count how often each status code occurs, most frequent first. | `cut -d' ' -f9 access.log \| sort \| uniq -c \| sort -nr` |
| Show the complete lines of the 3 servers with the most RAM (field 4), largest first. | `sort -t',' -k4 -nr servers.csv \| head -n 3` |
| Display the second logged-in user (alphabetical order). | `who \| cut -d' ' -f1 \| sort -u \| head -n 2 \| tail -n 1` |
| Display all group names of the system. | `cut -d':' -f1 /etc/group` |
| Show the 3 most frequent words of words.txt. | `sort words.txt \| uniq -c \| sort -nr \| head -n 3` |

---

## 10. Redirections & opérateurs

| Symbole | Effet |
| --- | --- |
| `>` | écrit dans un fichier (écrase) |
| `>>` | ajoute à la fin |
| `<` | lit depuis un fichier |
| `2>` | redirige les erreurs |
| `2>/dev/null` | jette les erreurs |
| `&>` | sortie **et** erreurs (= `> f 2>&1`) |
| `\|` | sortie → entrée de la commande suivante |
| `tee f` | écran **et** fichier |
| `> f` (seul) | vide le fichier |

| Opérateur | La 2ᵉ commande s'exécute… |
| --- | --- |
| `cmd1 ; cmd2` | toujours |
| `cmd1 && cmd2` | seulement si cmd1 **réussit** (code $0$) |
| `cmd1 \|\| cmd2` | seulement si cmd1 **échoue** (code $\neq 0$) |

Exemple : `mkdir archive && echo "archive ready"`

### Typical exam questions

| Question | Answer |
| --- | --- |
| Save the last 3 lines of access.log in a new file last3.txt (nothing on the screen). | `tail -n 3 access.log > last3.txt` |
| Create the directory archive and, ONLY if that succeeded, print archive ready. | `mkdir archive && echo "archive ready"` |
| Add username, hostname and date, separated by ":", to logging.txt without overwriting it. | `echo "$USER:$(hostname):$(date)" >> logging.txt` |
| Show the output of ls -la on screen AND save it to list.txt. | `ls -la \| tee list.txt` |
| Send both normal output and errors of a command to all.txt. | `cmd &> all.txt` |
| Empty the file visitors.log. | `> visitors.log` |

---

## 11. Variables, guillemets, alias

| Variable | Contenu |
| --- | --- |
| `$USER` | nom d'utilisateur |
| `$HOME` | dossier personnel |
| `$SHELL` | shell de connexion |
| `$PATH` | dossiers où chercher les commandes |
| `$PWD` | dossier courant |
| `$?` | code de retour de la dernière commande |

| Écriture | Résultat |
| --- | --- |
| `echo "Hello $USER"` | variable **remplacée** |
| `echo 'Hello $USER'` | texte **littéral** |
| `echo "Today: $(date +%Y-%m-%d)"` | résultat d'une commande |
| `echo -e "a\nb\tc"` | interprète `\n` et `\t` |

Alias (aucun espace autour de `=`) :

```bash
alias logs='cat access.log'
alias ll='ls -lah'
```

### Typical exam questions

| Question | Answer |
| --- | --- |
| Print "Logged in as <your user name>, home is <your home directory>" using variables. | `echo "Logged in as $USER, home is $HOME"` |
| Create an alias logs that shows the content of access.log. | `alias logs='cat access.log'` |
| Print USER=, HOME=, SHELL= and PATH= with the real values. | `echo "USER=$USER"` (same for HOME, SHELL, PATH) |
| Print today's date as YYYY-MM-DD. | `date +%Y-%m-%d` |
| Print two lines with a tab between words, using echo. | `echo -e "line1\nline2\tcol"` |
| Print $USER literally, without replacing it. | `echo '$USER'` |

---

## 12. Liens & inodes

Un **inode** = les données sur le disque. Un nom de fichier = une étiquette qui pointe vers un inode.

| | Hard link | Lien symbolique |
| --- | --- | --- |
| Création | `ln cible nom` | `ln -s cible nom` |
| Pointe vers | le même inode | le **chemin** de la cible |
| Inode | identique | différent |
| Cible supprimée ou renommée | fonctionne encore | **cassé** |
| Vers un dossier | non | oui |
| `ls -l` | fichier normal | `nom -> cible` |

$$
\texttt{ln [-s]}\ \underbrace{\texttt{CIBLE\_EXISTANTE}}_{1^{\text{er}}}\ \underbrace{\texttt{NOUVEAU\_NOM}}_{2^{\text{e}}} \qquad (\text{même ordre que } \texttt{cp})
$$

| Commande | Effet |
| --- | --- |
| `ls -li` | voir les inodes |
| `readlink lien` | cible d'un symlink |
| `file lien` | `symbolic link to ...` |
| `rm lien` / `unlink lien` | supprime le lien, pas la cible |
| `find / -samefile f 2>/dev/null` | trouver les hard links |

### Typical exam questions

| Question | Answer |
| --- | --- |
| Create a symbolic link current.log that points to access.log. | `ln -s access.log current.log` |
| Create a HARD link hardlink.txt to original.txt. | `ln original.txt hardlink.txt` |
| Create a link myscript.sh to /bin/testscript.sh that still works if the source is renamed. | `ln /bin/testscript.sh myscript.sh` |
| Check with file whether softlink.txt is a symbolic link. | `file softlink.txt` |
| Remove the symbolic link softlink.txt (not the original). | `rm softlink.txt` |
| Find the hard link of /usr/bin/unzip without errors. | `find / -samefile /usr/bin/unzip 2>/dev/null` |

---

## 13. Archives : tar, gzip, zip

| Lettre | Sens |
| --- | --- |
| `c` | create |
| `x` | extract |
| `t` | lister |
| `f` | fichier archive (**juste avant son nom**) |
| `v` | verbeux |
| `z` / `j` / `J` | gzip / bzip2 / xz |
| `-C d` | extraire dans le dossier `d` |

| Tâche | Commande |
| --- | --- |
| archive gzip des .log | `tar -czf logs.tar.gz *.log` |
| archive bzip2 | `tar -cjf p.tar.bz2 project` |
| lister | `tar -tf logs.tar.gz` |
| extraire ailleurs | `tar -xzf p.tar.gz -C backup_test` |
| un seul fichier | `gzip f` / `gunzip f.gz` |
| zip | `zip -r p.zip project` / `unzip p.zip` |

### Typical exam questions

| Question | Answer |
| --- | --- |
| Create a tar archive project.tar of the directory project. | `tar -cf project.tar project` |
| Create a gzip-compressed archive project.tar.gz of project. | `tar -czf project.tar.gz project` |
| Create logs.tar.gz that contains all .log files of ~/exam. | `tar -czf logs.tar.gz *.log` |
| Create a bzip2-compressed archive project.tar.bz2 of project. | `tar -cjf project.tar.bz2 project` |
| List the contents of project.tar without extracting it. | `tar -tf project.tar` |
| Extract project.tar.gz into the directory backup_test. | `tar -xzf project.tar.gz -C backup_test` |

---

## 14. Permissions

Lecture de `ls -l` :

$$
\underbrace{-}_{\text{type}}\ \underbrace{\texttt{rwx}}_{u}\ \underbrace{\texttt{r-x}}_{g}\ \underbrace{\texttt{---}}_{o}
\qquad \text{type : } - \text{ fichier},\ d \text{ dossier},\ l \text{ lien}
$$

### Octal

$$
r = 4 \qquad w = 2 \qquad x = 1 \qquad \text{chiffre} = r + w + x
$$

| Droits | Calcul | Chiffre |
| --- | --- | --- |
| `rwx` | $4+2+1$ | $7$ |
| `rw-` | $4+2+0$ | $6$ |
| `r-x` | $4+0+1$ | $5$ |
| `r--` | $4+0+0$ | $4$ |
| `---` | $0$ | $0$ |

| Octal | Symbolique | Usage |
| --- | --- | --- |
| `755` | `rwxr-xr-x` | scripts, dossiers |
| `750` | `rwxr-x---` | owner tout, groupe lit/exécute, autres rien |
| `700` | `rwx------` | dossier privé |
| `644` | `rw-r--r--` | fichier normal |
| `640` | `rw-r-----` | fichier partagé avec le groupe |
| `600` | `rw-------` | fichier privé |
| `444` | `r--r--r--` | lecture seule |
| `777` | `rwxrwxrwx` | **dangereux** |

### Symbolique

$$
\underbrace{u,g,o,a}_{\text{qui}}\ \underbrace{+,-,=}_{\text{opération}}\ \underbrace{r,w,x}_{\text{droits}}
$$

| Commande | Effet |
| --- | --- |
| `chmod u+x f` | ajoute x au propriétaire |
| `chmod go-w f` | retire w au groupe et aux autres |
| `chmod u=rw,g=r,o= f` | exactement `rw-r-----` |
| `chmod a=r f` | lecture seule pour tous |
| `chmod u+x,go-w f` | plusieurs changements |
| `chmod 644 d/*` | tous les fichiers d'un dossier, depuis l'extérieur |
| `chmod -R 755 d` | récursif |

### Droits sur un dossier

| Droit | Sur un dossier |
| --- | --- |
| `r` | lister le contenu |
| `w` | créer / supprimer des fichiers dedans |
| `x` | entrer dedans (`cd`) |

### umask

$$
\text{fichiers : } 666 - \text{umask} \qquad \text{dossiers : } 777 - \text{umask}
$$

$$
\text{umask } 022 \;\Rightarrow\; \text{fichier } 644,\ \text{dossier } 755
$$

### Bits spéciaux (4ᵉ chiffre, devant)

| Bit | Valeur | Symbolique | Effet |
| --- | --- | --- | --- |
| Setuid | $4$ | `u+s` | s'exécute avec les droits du propriétaire (`/usr/bin/passwd`) |
| Setgid | $2$ | `g+s` | les fichiers créés héritent du groupe du dossier |
| Sticky | $1$ | `+t` | on ne supprime que ses propres fichiers (`/tmp`) |

Exemple : `chmod 1777 shared` $\Rightarrow$ `drwxrwxrwt`

### Propriétaire

| Commande | Effet |
| --- | --- |
| `chown alice f` | propriétaire |
| `chown alice:devs f` | propriétaire et groupe |
| `chgrp devs f` | groupe seul |

> Pourquoi 777 est dangereux : n'importe quel utilisateur peut lire, modifier, supprimer ou exécuter le fichier, par exemple y injecter du code malveillant.

### Typical exam questions

| Question | Answer |
| --- | --- |
| Set scripts/backup.sh to: owner read, write and execute; group read and execute; others nothing. | `chmod 750 scripts/backup.sh` |
| Give a file read-only for everyone (octal). | `chmod 444 file` |
| Give a file rw------- (symbolic). | `chmod u=rw,g=,o= file` |
| Give a script rwxr-xr-x (symbolic). | `chmod u=rwx,g=rx,o=rx script.sh` |
| Set ALL files in datadir to rw-r--r--, from outside the directory, with a wildcard. | `chmod 644 ~/lab10/datadir/*` |
| Make script.sh executable for the user and remove write for group and others. | `chmod u+x,go-w script.sh` |
| Make ~/script_s.sh executable for everyone (symbolic). | `chmod a+x ~/script_s.sh` |
| Set the sticky bit on the directory shared. | `chmod +t shared` |
| Make new files in team inherit the group of the directory. | `chmod g+s team` |
| Change the owner of report.txt to alice and the group to devs. | `chown alice:devs report.txt` |

---

## 15. Utilisateurs & fichiers système

| Commande | Effet |
| --- | --- |
| `whoami` / `id -un` | nom d'utilisateur |
| `id` | UID, GID, groupes |
| `id -u` / `id -g` | UID / GID principal |
| `id -Gn` | tous les groupes (noms) |
| `who` | utilisateurs connectés |
| `which passwd` | chemin d'un programme |
| `type tac` | commande interne, alias ou programme |

Format d'une ligne de `/etc/passwd` (7 champs séparés par `:`) :

$$
\underbrace{\texttt{user}}_{1}:\underbrace{\texttt{x}}_{2}:\underbrace{\texttt{UID}}_{3}:\underbrace{\texttt{GID}}_{4}:\underbrace{\texttt{GECOS}}_{5}:\underbrace{\texttt{home}}_{6}:\underbrace{\texttt{shell}}_{7}
$$

| Fichier | Contenu |
| --- | --- |
| `/etc/passwd` | comptes utilisateurs |
| `/etc/group` | groupes |
| `/etc/shadow` | mots de passe chiffrés (root seulement) |
| `/etc/skel/` | modèle copié dans le home d'un nouvel utilisateur |

Si le compte vient d'un serveur (LDAP), utilise `getent passwd "$USER"` au lieu de `grep` dans `/etc/passwd`.

### Typical exam questions

| Question | Answer |
| --- | --- |
| Show your username, UID, GID and all your groups. | `id` |
| Show only your username. | `whoami` |
| Show ALL groups you are a member of, one per line. | `id -Gn \| tr ' ' '\n'` |
| Show the GECOS (comment) field of your account. | `getent passwd "$USER" \| cut -d: -f5` |
| Retrieve all usernames with awk. | `awk -F':' '{print $1}' /etc/passwd` |
| Show the users who are logged in. | `who` |
| Show the full path of the command passwd. | `which passwd` |
| Show only the mount points that contain "config". | `mount \| grep config` |

---

## 16. Processus & ressources

| Commande | Effet |
| --- | --- |
| `ps aux` | tous les processus |
| `ps aux \| grep firefox` | trouver un processus |
| `top` / `htop` | temps réel (`q` pour quitter) |
| `kill PID` / `kill -9 PID` | arrêt propre / forcé |
| `pkill nom` | arrêt par nom |
| `cmd &` | arrière-plan |
| `jobs` / `fg` / `bg` | gérer les tâches |
| `Ctrl+Z` / `Ctrl+C` | pause / arrêt |
| `df -h` | espace disque |
| `du -sh d` | taille d'un dossier |
| `free -h` | mémoire vive |
| `uname -a` | noyau |

### Typical exam questions

| Question | Answer |
| --- | --- |
| List all running processes. | `ps aux` |
| Find the process of firefox. | `ps aux \| grep firefox` |
| Force-stop the process with PID 1234. | `kill -9 1234` |
| Stop all processes named firefox. | `pkill firefox` |
| Run sleep 200 in the background. | `sleep 200 &` |
| Show the free disk space in human-readable format. | `df -h` |
| Show the total size of the directory project. | `du -sh project` |
| Show the memory usage in human-readable format. | `free -h` |

---

## 17. Scripts Bash

### Structure type (modèle examen)

```bash
#!/bin/bash
LOG="$HOME/exam/visitors.log"

if [ "$#" -gt 1 ]; then
    echo "Error: use at most one option (-s or -c)."
    exit 1
fi

case "$1" in
    "")
        read -p "Name: " name
        read -p "Company: " company
        read -p "Host: " host
        echo "$name;$company;$host;$(date +%Y-%m-%d)" >> "$LOG"
        ;;
    -s)
        read -p "Host: " host
        grep ";$host;" "$LOG"
        ;;
    -c)
        > "$LOG"
        echo "Visitor log cleared."
        ;;
    *)
        echo "Invalid option. Use -s to search or -c to clear."
        exit 1
        ;;
esac
```

Puis : `chmod u+x examscript.sh` et teste `./examscript.sh`, `./examscript.sh -s`, `./examscript.sh -x`, `./examscript.sh -s -c`.

### Briques

| Brique | Syntaxe |
| --- | --- |
| shebang | `#!/bin/bash` (1ʳᵉ ligne) |
| variable | `nom="valeur"` (**pas d'espace** autour de `=`) |
| lire une saisie | `read -p "Question: " var` |
| saisie masquée | `read -sp "Password: " pass` |
| calcul | `total=$(( a + b ))` |
| résultat d'une commande | `d=$(date +%Y-%m-%d)` |
| arguments | `$1`, `$2`, nombre : `$#` |

### Tests `[ ... ]` (espaces obligatoires)

| Test | Vrai si… |
| --- | --- |
| `[ -f f ]` | fichier existe |
| `[ -d d ]` | dossier existe |
| `[ -e p ]` | chemin existe |
| `[ ! -f f ]` | fichier n'existe pas |
| `[ -z "$v" ]` | variable vide |
| `[ "$a" = "$b" ]` | textes égaux |
| `[ "$n" -gt 1 ]` | $n > 1$ |

| Opérateur | Sens |
| --- | --- |
| `-eq` / `-ne` | $=$ / $\neq$ |
| `-lt` / `-le` | $<$ / $\leq$ |
| `-gt` / `-ge` | $>$ / $\geq$ |

### Boucle

```bash
for f in "$HOME"/lab10/*.txt; do
    echo "$f"
done
```

### Formats de date

| Format | Exemple |
| --- | --- |
| `date +%Y-%m-%d` | `2026-12-14` |
| `date +%Y-%m-%d_%H:%M:%S` | `2026-12-14_10:30:05` |

### Typical exam questions

| Question | Answer |
| --- | --- |
| Print an error and stop when more than one argument is given. | `if [ "$#" -gt 1 ]; then echo "Error: ..."; exit 1; fi` |
| Ask the visitor's name and store it. | `read -p "Name: " name` |
| APPEND one line with ; between the fields and the date. | `echo "$name;$company;$host;$(date +%Y-%m-%d)" >> "$LOG"` |
| Option -s: show only the lines for a given host. | `read -p "Host: " host` then `grep ";$host;" "$LOG"` |
| Option -c: empty the log and print a confirmation. | `> "$LOG"` then `echo "Visitor log cleared."` |
| Unknown option: print an exact message and stop. | `*) echo "Invalid option. Use -s to search or -c to clear."; exit 1 ;;` |
| If script.sh exists in the current directory, change its permissions; otherwise do nothing. | `if [ -f script.sh ]; then chmod u+x,go-w script.sh; fi` |
| Make the script executable and run it. | `chmod u+x examscript.sh` then `./examscript.sh` |

---

## 18. Pièges classiques

| Piège | Correct |
| --- | --- |
| `alias logs = 'cat access.log'` | `alias logs='cat access.log'` |
| `[$# -gt 1]` | `[ "$#" -gt 1 ]` |
| `tr 'a-z' 'A-Z' fichier` | `tr 'a-z' 'A-Z' < fichier` |
| `uniq -c` sans tri | `sort \| uniq -c` |
| `sort` sur des nombres | `sort -n` |
| `tar -cfz a.tar.gz` | `tar -czf a.tar.gz` (`f` juste avant le nom) |
| `ln -s current.log access.log` | `ln -s access.log current.log` |
| `grep ... \| wc -l` | `grep -c ...` |
| `sort \| uniq` | `sort -u` |
| chemin écrit en dur `/home/moi/...` | `$HOME/...` ou `~/...` |
| `echo` avec un texte approximatif | texte **exact** de l'énoncé |
| oublier `chmod u+x` sur le script | `chmod u+x script.sh` |
| `>` au lieu de `>>` dans le script | `>>` pour **ajouter** une ligne |
| en-tête CSV dans le résultat | `tail -n +2 f.csv \| ...` |
| `-c` vs `-C` dans grep | compter vs contexte |
