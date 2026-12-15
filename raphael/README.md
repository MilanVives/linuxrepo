# 🐧 Fiche Examen Linux — Raphaël

> **Version Markdown (Plan B natif sur GitHub)** — Si GitHub Pages est activé sur le dépôt, ouvre `index.html` via l'URL `github.io/.../raphael/` pour profiter du moteur de recherche instantané et du calculateur `chmod`. Sinon, utilise **Ctrl+F** sur cette page (chaque bloc possède un bouton Copier natif sur GitHub).

---

## ⚠️ Règles Critiques (SEB & `exam.txt`)

- **Ne jamais fermer SEB** : fermeture = soumission automatique.
- **`exam.txt` (via `nano`)** : 1 seule ligne de commande en face de chaque numéro, sans ajouter de lignes. (`Ctrl+O` puis Entrée = sauvegarder, `Ctrl+X` = quitter).
- **Dossier de travail implicite** : toutes les commandes sont supposées lancées depuis `exam` (`ls *.log` ou `find .` suffit).
- **Commande la plus courte préférée** : `grep -c` plutôt que `grep | wc -l` ; `sort -u` plutôt que `sort | uniq`.
- **Survie manuel** : `man find | grep -C 3 modified` (`-C` majuscule = contexte avant/après ; `-c` minuscule = compter).
- **Script (30 %)** : messages exacts demandés, toujours `$HOME` dans les chemins, `chmod +x script.sh`, ne pas sur-compliquer (`if [ "$#" -gt 1 ]` + `case "$1" in`).

---

## A. Globbing, Fichiers, Liens & Archives

```bash
# Globbing
ls *.log                          # Finit par .log (* = 0, 1 ou plusieurs caractères)
ls ?a*                            # 2e lettre = 'a' (? = exactement 1 caractère)
ls ?????                          # Exactement 5 caractères
ls [a-z]*                         # Commence par une minuscule
ls [!0-9]*                        # Ne commence PAS par un chiffre
ls -d .*t                         # Uniquement fichiers cachés finissant par 't'

# Liens
ln -s access.log current.log      # Lien symbolique (casse si cible renommée)
ln /bin/testscript.sh myscript.sh # Lien physique / hard link (survit au renommage)
find / -samefile /usr/bin/unzip 2>/dev/null   # Trouver un hard link en 1 commande
ls -li fichier && find / -inum <INODE> 2>/dev/null

# Archives tar
tar -czf logs.tar.gz *.log        # Créer archive .tar.gz
tar -tvf logs.tar.gz              # Lister contenu
tar -xvf logs.tar.gz -C /dossier  # Extraire dans /dossier
```

---

## B. Recherche (`find`), Redirections & Opérateurs

```bash
# find
find . -type f -name "*.sh"       # Fichiers réguliers .sh
find . -type d -name "log*"       # Dossiers
find . -type f -mtime -7          # Modifiés il y a MOINS de 7 jours (+7 = plus de 7j)
find / -name "*.sh" 2>/dev/null   # Depuis / sans erreurs

# Redirections
tail -n 3 access.log > last3.txt  # Écrase / crée (rien à l'écran)
> fichier.log                     # Vide le fichier
echo "texte" >> logging.txt       # Ajoute à la fin (append)
cmd 2>/dev/null                   # Masque les erreurs
cmd > out.log 2>&1                # Sortie normale + erreurs dans le même fichier

# Opérateurs sur 1 ligne
cmd1 ; cmd2                       # Exécute toujours cmd2
mkdir archive && echo "archive ready"  # Si cmd1 réussit
mkdir archive || echo "failed"         # Si cmd1 échoue

# Système & utilitaires
alias logs='cat access.log'       # Aucun espace autour de =
echo "User: $USER, Home: $HOME, Host: $(hostname), Date: $(date +%Y-%m-%d)"
diff -q text1.txt text2.txt       # Affiche uniquement s'ils diffèrent
who                               # Utilisateurs connectés
mount | grep config               # Points de montage contenant 'config'
ls -la /etc                       # Config système (détaillé + cachés)
```

---

## C. Pipelines (`|`) — Méthode « Narrow Down »

1. **Sauter en-tête CSV** : `tail -n +2 fichier.csv`
2. **Filtrer lignes** : `grep` (`-i` casse, `-v` exclure, `-c` compter, `-C 3` contexte)
3. **Isoler colonnes** : `cut -d',' -f3` ou `awk '{print $9}'` ou `awk -F':' '{print $1}'`
4. **Transformer** : `tr ':' ' '`, `tr -s ' '`, `sed 's/ancien/nouveau/g'`
5. **Trier / Compter / Couper** : `sort -u`, `sort | uniq -c | sort -nr`, `sort -t',' -k4,4nr`, `head -n 3`, `tail -n 3`, `wc -l`

```bash
grep -c 404 access.log
tail -n +2 servers.csv | cut -d',' -f3 | sort -u
cut -d' ' -f2 access.log | sort | uniq -c | sort -nr
tail -n +2 servers.csv | sort -t',' -k4,4nr | head -n 3
sed 's/Gent/Ghent/g' servers.csv
awk -F':' '{print $1}' /etc/passwd
cut -d':' -f1 /etc/group
```

> **`/etc/passwd`** (`:`) : `1`=username, `3`=UID, `6`=home, `7`=shell.  
> **`/etc/group`** (`:`) : `1`=nom du groupe.

---

## D. Permissions (`chmod`)

- **Octal** : `4` = read (`r`), `2` = write (`w`), `1` = execute (`x`) → `7=rwx`, `6=rw-`, `5=r-x`, `4=r--`, `0=---`.
- **Symbolique** : `u` (user), `g` (group), `o` (others), `a` (all) avec `+`, `-`, `=`.

```bash
chmod 750 fichier
chmod -R 755 dossier
chmod 740 bestanden_o/*
chmod a+x ~/script_s.sh
chmod u=rwx,g=r,o= fichier
```

---

## E. Scripting Bash (voir aussi `template_script.sh`)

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

---

## F. Exemples d'Examens Corrigés (`Example Exam` + `Trial Exam`)

```bash
# Example Exam Linux (Q1 à Q15)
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
