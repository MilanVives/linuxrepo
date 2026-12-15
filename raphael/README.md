# 🐧 Fiche Examen Linux — Raphaël (Version Finale)

> **Version interactive GitHub Pages (FR / EN) :** ouvre `https://milanvives.github.io/linuxrepo/raphael/` (ou `.../?lang=en` directement en anglais) pour le moteur par intention, la banque de 56 questions potentielles, l'assembleur de pipelines, le générateur de script Bash et le calculateur `chmod` avec bits spéciaux.  
> Ce `README.md` est ton **Plan B complet** consultable sur GitHub avec `Ctrl+F`.

---

## ⚠️ Règles Critiques (SEB & `exam.txt`)

- **Ne jamais fermer SEB** : fermeture = soumission automatique.
- **`exam.txt` (via `nano`)** : 1 seule ligne de commande en face de chaque numéro, sans ajouter de lignes (`Ctrl+O` + Entrée = sauvegarder, `Ctrl+X` = quitter).
- **Dossier courant implicite** : toutes les commandes sont supposées lancées depuis `exam` (`ls *.log` ou `find .` suffit).
- **Commande la plus courte préférée** : `grep -c` plutôt que `grep | wc -l` ; `sort -u` plutôt que `sort | uniq`.
- **Survie manuel** : `man find | grep -C 3 modified` (`-C` majuscule = contexte avant/après ; `-c` minuscule = compter).
- **Script (30 %)** : textes EXACTS demandés, toujours `$HOME` dans les chemins, `chmod +x script.sh`, rester simple (`if [ "$#" -gt 1 ]` + `case "$1" in`).

---

## A. Globbing, Fichiers, Liens & Archives

```bash
# Globbing (jokers) & options ls utiles
ls *.log                          # Finit par .log (* = 0, 1 ou plusieurs caractères)
ls ?a*                            # 2e lettre = 'a' (? = exactement 1 caractère)
ls ?????                          # Exactement 5 caractères
ls [a-z]*                         # Commence par une minuscule
ls [!0-9]*                        # Ne commence PAS par un chiffre
ls *.{jpg,png}                    # Expansion d'accolades {a,b}
ls -d .*t                         # Uniquement fichiers cachés finissant par 't'
ls -lh                            # Tailles lisibles (K, M, G)
ls -lt                            # Tri par date de modification

# Gestion & inspection
mkdir -p a/b/c                    # Crée toute l'arborescence
mkdir -m 700 dossier              # Crée le dossier avec permissions 700
cp -r src/ dest/                  # Copie récursive d'un dossier
rm -rf dossier                    # Suppression récursive forcée (rm -i = confirmation)
stat notes.txt                    # Détails complets (taille, inode, droits, dates)
stat -c %a ~                      # Droits en octal uniquement
tail -f access.log                # Suit un log en temps réel

# Liens
ln -s access.log current.log      # Lien symbolique (casse si cible renommée)
readlink current.log              # Affiche la cible d'un lien symbolique
unlink current.log                # Supprime le lien (pas l'original)
ln /bin/testscript.sh myscript.sh # Hard link (survit au renommage)
find / -samefile /usr/bin/unzip 2>/dev/null   # Trouver un hard link en 1 commande
ls -li fichier && find / -inum <INODE> 2>/dev/null

# Archives & compression
tar -czf logs.tar.gz *.log        # Créer .tar.gz  (gzip)
tar -cjf proj.tar.bz2 projet      # Créer .tar.bz2 (bzip2)
tar -cJf proj.tar.xz projet       # Créer .tar.xz  (xz)
tar -tvf logs.tar.gz              # Lister contenu sans extraire
tar -xvf logs.tar.gz -C /dossier  # Extraire dans /dossier
gzip fichier && gunzip fichier.gz # Compresser / décompresser un seul fichier
zip -r projet.zip projet && unzip projet.zip
```

---

## B. Recherche (`find`), Redirections, Processus & Système

```bash
# find complet
find . -type f -name "*.sh"       # Fichiers réguliers .sh
find . -type d -name "log*"       # Dossiers
find ~ -iname "rapport*"          # Par nom, insensible à la casse
find . -maxdepth 1 -name "*.log"  # Sans descendre dans les sous-dossiers
find . -type f -mtime -7          # Modifiés il y a MOINS de 7 jours (+7 = plus de 7j)
find . -size +10M                 # Fichiers de plus de 10 Mo
find . -perm 777                  # Fichiers avec droits 777
find / -name "*.sh" 2>/dev/null   # Depuis / sans erreurs
find . -name "*.tmp" -delete      # Trouver et supprimer
find /data -name "*.odf" -exec cp {} /backup/ \;     # Trouver et copier
find . -name "*.sh" -exec chmod u+x {} \;            # Trouver et appliquer chmod

# Redirections & tee
tail -n 3 access.log > last3.txt  # Écrase / crée (rien à l'écran)
> fichier.log                     # Vide le fichier
echo "texte" >> logging.txt       # Ajoute à la fin (append)
ls -la | tee list.txt             # Affiche à l'écran ET écrit dans le fichier (tee -a = append)
cmd 2>/dev/null                   # Masque les erreurs (stderr)
cmd &> tout.txt                   # Sortie normale + erreurs (équivalent de > tout.txt 2>&1)

# Opérateurs sur 1 ligne, guillemets & alias
cmd1 ; cmd2                                  # Exécute toujours cmd2
mkdir archive && echo "archive ready"        # Si cmd1 réussit
mkdir archive || echo "archive failed"       # Si cmd1 échoue
echo 'Littéral: $USER'                       # '...' bloque toute interprétation
echo -e "ligne1\nligne2\tcol"                # -e active \n et \t
alias logs='cat access.log'                  # Aucun espace autour de =
echo "User: $USER, Home: $HOME, Host: $(hostname), Date: $(date +%Y-%m-%d)"

# Processus & ressources système
ps aux                            # Tous les processus du système
ps aux | grep firefox             # Trouver le PID d'un processus
top                               # Temps réel (q pour quitter)
kill 1234                         # Arrêt propre du PID 1234
kill -9 1234                      # Arrêt forcé
pkill firefox                     # Arrêt par nom
sleep 200 &                       # Exécution en arrière-plan (&)
jobs                              # Tâches en arrière-plan (fg / bg / Ctrl+Z)
df -h                             # Espace disque libre
du -sh dossier                    # Taille d'un dossier
free -h                           # Mémoire RAM utilisée/libre
uname -a                          # Infos noyau et machine
uptime                            # Durée depuis démarrage
env                               # Variables d'environnement

# Identification, comparaison & système (Ch. 23)
which passwd                      # Chemin de l'exécutable dans $PATH
type tac                          # Builtin du shell ou binaire externe
whatis ls                         # Description en 1 ligne
file monfichier                   # Type réel du fichier
diff -q text1.txt text2.txt       # Affiche uniquement s'ils diffèrent
comm f1.txt f2.txt                # Compare deux fichiers TRIÉS (-12 = communs)
id                                # UID, GID et tous les groupes
whoami                            # Utilisateur effectif actuel
who                               # Utilisateurs connectés
mount | grep config               # Points de montage contenant 'config'
ls -la /etc                       # Config système (détaillé + cachés)
```

> **Fichiers système clés (Ch. 23) :**
> - `/etc/passwd` (`:`) : `1`=username, `3`=UID, `4`=GID, `6`=home, `7`=shell
> - `/etc/group` (`:`) : `1`=nom du groupe, `3`=GID, `4`=membres
> - `/etc/shadow` : mots de passe chiffrés (lisible uniquement par `root`)
> - `/etc/skel/` : fichiers modèles copiés automatiquement dans le home d'un nouvel utilisateur

---

## C. Pipelines (`|`), Regex `grep`, `sed`, `tr` & `awk`

1. **Sauter en-tête CSV** : `tail -n +2 fichier.csv`
2. **Filtrer lignes (`grep`)** : `-i` casse, `-v` exclure, `-c` compter, `-C 3` contexte, `-n` numéros, `-w` mot entier, `-r` récursif, `-E 'A|B'` OU, `'^debut'`, `'fin$'`
3. **Isoler colonnes** : `cut -d',' -f3`, `cut -c1-5` (caractères), ou `awk`
4. **Transformer** : `tr 'a-z' 'A-Z' < f`, `tr -d ',' < f`, `tr -s ' '`, `sed 's/a/b/g'`, `sed -i`, `sed '/motif/d'`, `sed -n '2,5p'`
5. **Trier / Compter / Couper** : `sort -u`, `sort | uniq -c | sort -nr`, `sort -t',' -k4,4nr`, `head -n 3`, `tail -n 3`, `wc -l` / `wc -w` (mots) / `wc -c` (octets)

```bash
# Pipelines classiques
grep -c 404 access.log
grep -E 'ERROR|WARN' sample.log
tail -n +2 servers.csv | cut -d',' -f3 | sort -u
cut -d' ' -f2 access.log | sort | uniq -c | sort -nr
tail -n +2 servers.csv | sort -t',' -k4,4nr | head -n 3
sed 's/Gent/Ghent/g' servers.csv
sed -n '2,5p' data.txt
sed '/Linux/d' data.txt
tr 'a-z' 'A-Z' < fichier
tr -d ',' < fichier

# awk (commande « surprise »)
awk -F':' '{print $1}' /etc/passwd                  # Tous les usernames
awk -F':' '$3 >= 1000 {print $1}' /etc/passwd       # Condition : UID >= 1000
awk '{print $NF}' fichier.txt                       # Dernière colonne ($NF)
awk -F',' '$4 > 32 {print $1, $4}' servers.csv      # Filtrer col numérique CSV
awk '{print $9}' access.log                         # 9e col (espaces multiples)
```

---

## D. Permissions, Propriété & Bits Spéciaux (Ch. 25–26)

- **Octal** : `4` = read (`r`), `2` = write (`w`), `1` = execute (`x`) → `7=rwx`, `6=rw-`, `5=r-x`, `4=r--`, `0=---`.
- **Symbolique** : `u` (user), `g` (group), `o` (others), `a` (all) avec `+`, `-`, `=`.
- **Bits spéciaux (1er chiffre octal : 4-2-1)** :
  - **Sticky bit (`1` / `+t`)** : empêche de supprimer les fichiers des autres dans un dossier partagé (ex. `/tmp`).
  - **Setgid (`2` / `g+s`)** : les nouveaux fichiers créés dans le dossier héritent du groupe du dossier.
  - **Setuid (`4` / `u+s`)** : exécuté avec les droits du propriétaire (ex. `/usr/bin/passwd`).

```bash
chmod 750 fichier
chmod -R 755 dossier
chmod 740 bestanden_o/*
chmod a+x ~/script_s.sh
chmod u=rwx,g=r,o= fichier
chown user:group fichier          # Propriétaire et groupe
chgrp group fichier               # Groupe uniquement
umask -S                          # Masque par défaut en lettres
mkdir -m 700 dossier              # Créer avec droits directs
chmod +t dossier                  # Sticky bit (ou chmod 1775 dossier)
chmod g+s dossier                 # Setgid     (ou chmod 2770 dossier)
chmod u+s fichier                 # Setuid     (ou chmod 4755 fichier)
```

---

## E. Scripting Bash (Ch. 20–22 — 30 % de la note)

```bash
#!/bin/bash
LOG="$HOME/exam/visitors.log"

if [ "$#" -gt 1 ]; then
    echo "Error: too many arguments."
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
        grep "$host" "$LOG"
        ;;
    -c)
        > "$LOG"
        echo "Log cleared."
        ;;
    *)
        echo "Invalid option."
        exit 1
        ;;
esac
```

```bash
# Briques Bash (ESPACES obligatoires dans [ ... ] !)
[ -f "$f" ]   [ -d "$d" ]   [ -e "$p" ]   [ -w "$f" ]   [ -x "$f" ]   [ ! -f "$f" ]
[ "$a" -eq "$b" ]   # -ne !=, -lt <, -gt >, -le <=, -ge >=
[ "$a" = "$b" ]     # != différent ; [ -z "$var" ] = vide
read -sp "Password: " pass && echo ""
(( sum = a + b ))   # ou sum=$(( a + b ))
for f in *.txt; do echo "$f"; done
```

---

## F. Exemples d'Examens Corrigés (`Example Exam` Q1–Q15)

```bash
who | cut -d' ' -f1 | sort -u | head -n 2 | tail -n 1        # Q1: 2e user connecté (alpha)
awk -F':' '{print $1}' /etc/passwd                           # Q2: tous les users avec awk
echo "$USER:$(hostname):$(date)" >> logging.txt              # Q3: log sans écraser
diff -q text1.txt text2.txt                                  # Q4: diff seulement si différent
ln /bin/testscript.sh myscript.sh                            # Q5: hard link
mkdir bestanden_o && touch bestanden_o/octfile{1,2,3} && chmod 755 bestanden_o # Q6
chmod 740 bestanden_o/*                                      # Q7: droits du contenu
touch ~/script_s.sh && chmod a+x ~/script_s.sh               # Q8: +x symbolique pour tous
ls -la /etc                                                  # Q9: config système détaillé
cut -d':' -f1 /etc/group                                     # Q10: noms des groupes
find / -samefile /usr/bin/unzip 2>/dev/null                  # Q11: hardlink de unzip
mount | grep config                                          # Q12: mount points 'config'
find / -name "*.sh" 2>/dev/null                              # Q13: tous les .sh depuis /
wc -l ~/*.txt                                                # Q14: nb lignes par .txt du home
ls -d .*t                                                    # Q15: fichiers cachés finissant par t
```
