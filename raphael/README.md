# 🐧 Fiche Examen Linux — Raphaël (Complète)

> **Version interactive GitHub Pages :** ouvre `https://milanvives.github.io/linuxrepo/raphael/` pour l'assistant par intention, la banque de 45+ questions potentielles, l'assembleur de pipelines, le générateur de script Bash et le calculateur `chmod` (avec bits spéciaux).  
> Ce `README.md` sert de **Plan B complet** consultable directement sur GitHub avec `Ctrl+F`.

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
# Globbing (jokers)
ls *.log                          # Finit par .log (* = 0, 1 ou plusieurs caractères)
ls ?a*                            # 2e lettre = 'a' (? = exactement 1 caractère)
ls ?????                          # Exactement 5 caractères
ls [a-z]*                         # Commence par une minuscule
ls [!0-9]*                        # Ne commence PAS par un chiffre
ls -d .*t                         # Uniquement fichiers cachés finissant par 't'

# Gestion fichiers/dossiers & arrière-plan
mkdir -p a/b/c                    # Crée toute l'arborescence
mkdir -m 700 dossier              # Crée le dossier avec permissions 700
cp -r src/ dest/                  # Copie récursive d'un dossier
rm -rf dossier                    # Suppression récursive forcée
sleep 200 &                       # Exécution en arrière-plan (&)

# Liens
ln -s access.log current.log      # Lien symbolique (casse si cible renommée)
ln /bin/testscript.sh myscript.sh # Hard link (survit au renommage)
find / -samefile /usr/bin/unzip 2>/dev/null   # Trouver un hard link en 1 commande
ls -li fichier && find / -inum <INODE> 2>/dev/null

# Archives tar (.tar.gz)
tar -czf logs.tar.gz *.log        # Créer archive gzip (c=create, z=gzip, f=file)
tar -tvf logs.tar.gz              # Lister contenu
tar -xvf logs.tar.gz -C /dossier  # Extraire dans /dossier
```

---

## B. Recherche (`find`), Redirections, Guillemets & Système

```bash
# find & -exec
find . -type f -name "*.sh"       # Fichiers réguliers .sh
find . -type d -name "log*"       # Dossiers
find . -type f -mtime -7          # Modifiés il y a MOINS de 7 jours (+7 = plus de 7j)
find / -name "*.sh" 2>/dev/null   # Depuis / sans erreurs
find /data -name "*.odf" -exec cp {} /backup/ \;   # Trouver et copier chaque fichier

# Redirections & tee
tail -n 3 access.log > last3.txt  # Écrase / crée (rien à l'écran)
> fichier.log                     # Vide le fichier
echo "texte" >> logging.txt       # Ajoute à la fin (append)
ls -la | tee list.txt             # Affiche à l'écran ET écrit dans le fichier (tee -a = append)
cmd 2>/dev/null                   # Masque les erreurs (stderr)
cmd > out.log 2>&1                # Sortie normale + erreurs dans le même fichier

# Opérateurs sur 1 ligne
cmd1 ; cmd2                                  # Exécute toujours cmd2
mkdir archive && echo "archive ready"        # Si cmd1 réussit
mkdir archive || echo "archive failed"       # Si cmd1 échoue

# Guillemets, echo -e & alias
echo 'Littéral: $USER'            # '...' bloque toute interprétation
echo "Interprété: $USER"          # "..." interprète $VAR et $(cmd)
echo -e "ligne1\nligne2\tcol"     # -e active \n (saut de ligne) et \t (tabulation)
alias logs='cat access.log'       # Aucun espace autour de =
echo "User: $USER, Home: $HOME, Host: $(hostname), Date: $(date +%Y-%m-%d)"

# Identification, comparaison & système (Ch. 23)
which passwd                      # Chemin de l'exécutable dans $PATH
type tac                          # Builtin du shell ou binaire externe
file monfichier                   # Type réel du fichier (au-delà de l'extension)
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

## C. Pipelines (`|`) & `awk` (Méthode « Narrow Down »)

1. **Sauter en-tête CSV** : `tail -n +2 fichier.csv`
2. **Filtrer lignes** : `grep` (`-i` casse, `-v` exclure, `-c` compter, `-C 3` contexte)
3. **Isoler colonnes** : `cut -d',' -f3` ou `awk`
4. **Transformer** : `tr ':' ' '`, `tr -s ' '`, `sed 's/ancien/nouveau/g'`
5. **Trier / Compter / Couper** : `sort -u`, `sort | uniq -c | sort -nr`, `sort -t',' -k4,4nr`, `head -n 3`, `tail -n 3`, `wc -l` / `wc -w` (mots) / `wc -c` (octets)

```bash
# Pipelines classiques
grep -c 404 access.log
tail -n +2 servers.csv | cut -d',' -f3 | sort -u
cut -d' ' -f2 access.log | sort | uniq -c | sort -nr
tail -n +2 servers.csv | sort -t',' -k4,4nr | head -n 3
sed 's/Gent/Ghent/g' servers.csv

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
# chmod standard
chmod 750 fichier
chmod -R 755 dossier
chmod 740 bestanden_o/*
chmod a+x ~/script_s.sh
chmod u=rwx,g=r,o= fichier

# Propriété & permissions par défaut
chown user:group fichier          # Changer propriétaire et groupe
chgrp group fichier               # Changer uniquement le groupe
umask                             # Masque octal (ex: 0022)
umask -S                          # Masque en symbolique
mkdir -m 700 dossier              # Créer avec permissions directes

# Bits spéciaux
chmod +t dossier                  # Sticky bit (ou chmod 1775 dossier)
chmod g+s dossier                 # Setgid     (ou chmod 2770 dossier)
chmod u+s fichier                 # Setuid     (ou chmod 4755 fichier)
```

---

## E. Scripting Bash (Ch. 20–22 — 30 % de la note)

### Squelette universel (`case`)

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

### Briques Bash à connaître pour adapter le script

```bash
# Tests fichiers (ESPACES obligatoires dans [ ... ] !)
[ -f "$f" ]                       # Fichier régulier existe
[ -d "$d" ]                       # Dossier existe
[ -w "$f" ]                       # Accessible en écriture (aussi -r, -x, -e)

# Tests numériques
[ "$a" -eq "$b" ]                 # ==  (-ne !=, -lt <, -gt >, -le <=, -ge >=)

# Tests texte & vide
[ "$a" = "$b" ]                   # Égalité chaîne (!= différent)
[ -z "$var" ]                     # Chaîne vide (-n non vide)

# Structure if / elif / else
if [ -z "$1" ]; then
    echo "Aucun argument"
elif [ "$1" = "-s" ]; then
    echo "Option -s"
else
    echo "Inconnu"
fi

# Saisie masquée, calculs & boucles
read -sp "Password: " pass && echo ""
(( sum = a + b ))                 # ou let "sum = a + b" ou sum=$(( a + b ))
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
