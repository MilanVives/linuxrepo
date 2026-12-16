# Guide pratique Linux — commandes et Bash

## Sommaire

- [Repères rapides](#repères-rapides)
- [Navigation](#navigation)
- [Fichiers et aide](#fichiers-et-aide)
- [Globbing et expansion](#globbing-et-expansion)
- [find et locate](#find-et-locate)
- [Variables et environnement](#variables-et-environnement)
- [grep](#grep)
- [cut et tr](#cut-et-tr)
- [sort, uniq, wc et comm](#sort-uniq-wc-et-comm)
- [head, tail, cat, tee et journaux](#head-tail-cat-tee-et-journaux)
- [sed et awk](#sed-et-awk)
- [Redirections et pipelines](#redirections-et-pipelines)
- [alias et opérateurs de contrôle](#alias-et-opérateurs-de-contrôle)
- [Archives, compression et dd](#archives-compression-et-dd)
- [Liens et inodes](#liens-et-inodes)
- [Permissions, chmod, chown et umask](#permissions-chmod-chown-et-umask)
- [Utilisateurs, groupes et sudo](#utilisateurs-groupes-et-sudo)
- [Processus et ressources](#processus-et-ressources)
- [Autres outils du cours](#autres-outils-du-cours)
- [Administration, comptes et commandes complémentaires](#administration-comptes-et-commandes-complémentaires)
- [Scripts Bash : modèles complets](#scripts-bash-modèles-complets)
- [Énoncé → commande une ligne](#énoncé-commande-une-ligne)
- [1. Historique, configuration et découverte](#1-historique-configuration-et-découverte)
- [2. Citations, expansions et opérateurs](#2-citations-expansions-et-opérateurs)
- [3. Redirections et flux avancés](#3-redirections-et-flux-avancés)
- [4. Globbing, dd et archivage avancé](#4-globbing-dd-et-archivage-avancé)
- [5. Filtres texte et expressions régulières — options](#5-filtres-texte-et-expressions-régulières-options)
- [6. Permissions et recherche find — formes avancées](#6-permissions-et-recherche-find-formes-avancées)
- [7. Comptes, groupes et connexion](#7-comptes-groupes-et-connexion)
- [8. Processus, système, réseau, journaux et paquets](#8-processus-système-réseau-journaux-et-paquets)
- [9. Scripts Bash : entrées, fonctions, tests et erreurs](#9-scripts-bash-entrées-fonctions-tests-et-erreurs)
- [Compléments de couverture pratique du cours](#compléments-de-couverture-pratique-du-cours)
- [10. Théorie du cours sans procédure pratique](#10-théorie-du-cours-sans-procédure-pratique)
- [Fiche de révision par objectif](#fiche-de-révision-par-objectif)
- [Checklist de couverture du cours](#checklist-de-couverture-du-cours)

## Repères rapides

| Objectif (aller directement) | Commande / section |
|---|---|
| Compter lignes, mots, fichiers ou occurrences | [Comptages](#sort-uniq-wc-et-comm) · [Modèle de comptage](#compter-lignes-mots-fichiers-et-occurrences) |
| Trier, classer ou trouver les plus fréquents | [sort/uniq](#sort-uniq-wc-et-comm) · [Une ligne](#énoncé-commande-une-ligne) |
| Archiver, compresser, inspecter, extraire | [Archives](#archives-compression-et-dd) · [Options avancées](#4-globbing-dd-et-archivage-avancé) |
| Chercher un fichier / motif dans son contenu | [find](#find-et-locate) · [grep](#grep) |
| Extraire/transformer des colonnes et texte | [cut/tr](#cut-et-tr) · [sed/awk](#sed-et-awk) |
| Régler droits, propriétaire et umask | [Permissions](#permissions-chmod-chown-et-umask) |
| Écrire / déboguer un script Bash | [Modèles](#scripts-bash-modèles-complets) · [Tests avancés](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| Administrer comptes et groupes | [Comptes/sudo](#utilisateurs-groupes-et-sudo) |
| Se repérer / aide | [Navigation](#navigation) · [Fichiers et aide](#fichiers-et-aide) |

```bash
# Afficher l'utilisateur, groupes et dossier courant
whoami; id; pwd
# Ouvrir l'aide de ls
man ls
```

⚠️ Piège : `cd` est une commande interne au shell ; `which cd` peut ne rien trouver, préférer `type cd`.

## Navigation

| Objectif | Commande |
|---|---|
| Dossier courant | `pwd` |
| Aller à un chemin | `cd /chemin` · `cd ..` · `cd ../..` · `cd -` · `cd ~` |
| Lister | `ls` · `ls -l` · `ls -a` · `ls -lh` · `ls -la` · `ls -lah` · `ls -1` · `ls -S` · `ls -n` · `ls -Z` · `ls -CF` · `ls -ld` · `ls -li` |
| Localiser commande | `type` · `which` · `whereis` · `command -v` |

```bash
# Voir dossier, fichiers cachés et tailles lisibles
pwd && ls -lah
# Aller au domicile puis revenir au dossier précédent
cd ~ && cd -
# Afficher le PATH élément par élément
printf '%s\n' "$PATH" | tr ':' '\n'
```

⚠️ Piège : `/` est la racine ; `~` est le dossier personnel. Citer les chemins qui contiennent des espaces.

## Fichiers et aide

| Objectif | Commande |
|---|---|
| Créer | `touch fichier` · `mkdir dossier` · `mkdir -p a/b` |
| Copier | `cp source cible` · `cp -i` · `cp -v` · `cp -r dossier cible` |
| Déplacer/renommer | `mv source cible` · `mv -i` · `mv -v` |
| Supprimer | `rm fichier` · `rm -i` · `rm -r dossier` · `rm -rf dossier` (forcé, destructif) · `rmdir dossier` |
| Afficher | `cat` · `cat -n` · `cat -A` · `cat -E` · `tac` · `less` · `more` · `strings -n N` |
| Éditer/télécharger | `nano fichier` · `wget URL` · `curl -O URL` |
| Aide | `man commande` · `man -k mot` · `apropos mot` · `whatis commande` · `commande --help` |

```bash
# Créer l'arborescence et trois fichiers vides
mkdir -p revision/sauvegarde && touch revision/{notes,commandes,exercices}.txt
# Copier, puis vérifier la copie
cp -iv revision/*.txt revision/sauvegarde/ && ls -l revision/sauvegarde/
# Voir les numéros de ligne et les caractères invisibles
cat -n -A revision/notes.txt
```

⚠️ Piège : `rm -r` et surtout `rm -rf` sont destructifs et ne demandent pas confirmation ; vérifier le chemin avant de lancer. `cp -r` est nécessaire pour copier un dossier.

## Globbing et expansion

| Objectif | Motif |
|---|---|
| Tout / extension | `*` · `*.txt` · `log*` · `*conf*` |
| Un caractère | `file?.txt` · `??.log` |
| Classe | `[abc]` · `[a-z]` · `[!0-9]` |
| Plusieurs chemins | `{src,doc,config}` · `{1..5}` · `{a..z}` |
| Motifs étendus (bash) | `shopt -s extglob`; `@(a|b)` · `*(motif)` · `?(motif)` · `!(motif)` |
| Récursif (bash) | `shopt -s globstar`; `**/*.log` |

```bash
# Lister les fichiers texte, sans passer par find
printf '%s\n' *.txt
# Développer une liste de noms
printf '%s\n' rapport_{janv,fev,mars}.{txt,csv}
# Créer plusieurs dossiers
mkdir -p projet/{src,doc,config}
```

⚠️ Piège : les jokers sont développés par le shell ; dans `find -name`, les protéger avec des guillemets (`'*.txt'`).

## find et locate

| Objectif | Commande |
|---|---|
| Nom/type | `find CHEMIN -name '*.txt'` · `-iname` · `-type f|d|l|c|b` |
| Taille | `-size 100c` · `+1M` · `-1k`; unités `c k M G` |
| Dates | `-mtime -7` · `+30` · `1`; `-atime -1` · `-ctime`; `-mmin -5` |
| Droits/propriétaire/UID-GID | `-perm 644` · `-perm -002` · `-perm /022` · `-executable` · `-writable` · `-user` · `-uid` · `-group` · `-gid` · `-nouser` · `-nogroup` |
| Combiner/action | `-o` · `!` · `-empty` · `-inum N` · `-exec CMD {} \;` · `-exec CMD {} +` · `-ok` · `-ls` · `-printf` |
| Recherche rapide | `locate motif` · `updatedb` |

```bash
# Trouver tous les fichiers .log récents
find . -type f -name '*.log' -mtime -7 -print
# Lister les fichiers de plus de 10 Mo
find /var -type f -size +10M -ls 2>/dev/null
# Demander confirmation avant suppression
find . -type f -name '*.tmp' -ok rm {} \\;
# Trouver puis afficher les fichiers contenant TODO
find . -type f -name '*.sh' -exec grep -nH 'TODO' {} +
# Trouver un inode précis (remplacer le numéro)
find . -inum 123456 -print
```

⚠️ Piège : `-mtime -7` signifie moins de 7 périodes de 24 h ; `-exec ... \;` termine l'action par un point-virgule échappé. Éviter `find / ... -delete` sans test préalable.

## Variables et environnement

| Objectif | Syntaxe |
|---|---|
| Affecter/lire | `nom=valeur` · `"$nom"` · `${nom}` |
| Exporter | `export NOM=valeur` · `export NOM` · `env` · `printenv NOM` |
| Variables utiles | `$HOME` · `$USER` · `$PWD` · `$PATH` · `$PS1` · `$SHELL` |
| Défaut/longueur/sous-chaîne | `${v:-defaut}` · `${#v}` · `${v:debut:longueur}` |
| Historique | `history` · `history 10` · `history -c` · `history | grep mot` |
| Configuration | `nano ~/.bashrc` · `source ~/.bashrc` |
| Commandes | `type` · `which` · `whereis` · `command -v` · `eval` (hors cours; prudence) |

```bash
# Affecter sans espaces autour du signe égal
nom="Ada Lovelace"
# Développer en protégeant les espaces
printf 'Bonjour %s\n' "$nom"
# Ajouter un dossier au début du PATH de cette session
export PATH="$HOME/bin:$PATH"
# Tester la présence d'un programme
command -v bash >/dev/null && echo "bash présent"
```

⚠️ Piège : `$nom` sans guillemets subit découpage et expansion des jokers ; écrire `"$nom"`.

## grep

| Objectif | Commande |
|---|---|
| Recherche | `grep motif fichier` · `-i` insensible casse · `-n` numéros · `-q` silencieux (statut seul) |
| Résumé/fichiers | `-c` compte lignes · `-l` fichiers positifs · `-L` fichiers négatifs |
| Filtrer | `-v` inverse · `-r` récursif · `-w` mot entier · `-F` littéral |
| Plusieurs/contextes | `-e motif` · `-A n` après · `-B n` avant · `-C n` autour |
| Regex | `^début` · `fin$` · `[0-9]` · `grep -E 'a|b'` · `egrep 'a|b'` (synonyme historique) · `grep -o` correspondances |
| Littéral / couleurs | `fgrep 'a.b' fichier` (synonyme historique de `grep -F`) · `grep --color=auto motif fichier` (colorer les correspondances; alias possible) |

```bash
# Chercher les erreurs sans tenir compte de la casse, numéro de ligne
 grep -in 'error' application.log
# Compter les lignes qui contiennent 404
 grep -c '404' access.log
# Lignes qui ne sont ni commentaires ni vides
 grep -v '^#' config.txt | grep -v '^$'
# Repérer deux mots avec une expression étendue
 grep -En 'ERROR|WARNING' application.log
# Contexte autour des correspondances
 grep -C 2 'Failed' auth.log
```

⚠️ Piège : `grep -c` compte les lignes correspondantes, pas toutes les occurrences ; code retour 1 signifie « aucune correspondance ».

## cut et tr

| Objectif | Commande |
|---|---|
| Colonnes | `cut -d DELIM -f N` · `-f 1,3` · `-f 2-` · `-f 1-3` · `-f 5-` · `-c 1-5` · `-c 1-10` · `-c 10-` |
| Caractères | `cut -c 1-5` |
| Traduire | `tr 'a-z' 'A-Z'` · `tr '[:lower:]' '[:upper:]'` |
| Supprimer/compresser | `tr -d '()'` · `tr -s ' '` |

```bash
# Champ username de /etc/passwd
cut -d: -f1 /etc/passwd
# Première et troisième colonnes CSV
cut -d, -f1,3 donnees.csv
# Plages de champs et de caractères
cut -d: -f1-3 /etc/passwd
cut -c1-10 fichier.txt; cut -c10- fichier.txt
# Convertir en minuscules puis enlever les parenthèses
tr '[:upper:]' '[:lower:]' < entree.txt | tr -d '()'
# Compresser les espaces répétés
tr -s ' ' < entree.txt
```

⚠️ Piège : `cut -d` découpe sur un caractère séparateur, pas sur une séquence de plusieurs espaces.

## sort, uniq, wc et comm

| Objectif | Commande |
|---|---|
| Trier | `sort` · `-r` inverse · `-n` numérique · `-kN` champ · `-t,` séparateur · `-f` casse ignorée · `-h` tailles lisibles · `-hr` tailles lisibles décroissantes · `-u` uniques · `-c` vérifie tri · `-d` dictionnaire · `-i` ignore non-imprimables |
| Dédupliquer/compter | `uniq` · `-c` compte · `-d` doublons · `-u` uniques · `-i` casse ignorée · `-f N` saute champs |
| Compter | `wc` · `-l` lignes · `-w` mots · `-c` octets · `-m` caractères |
| Comparer | `comm` · `-1` masque colonne 1 · `-2` masque 2 · `-3` masque commun |

```bash
# Compter les occurrences : uniq exige des lignes adjacentes identiques
sort noms.txt | uniq -c | sort -nr
# Trier une colonne numérique CSV
sort -t, -k3,3n salaires.csv
# Trier les tailles lisibles de la plus grande à la plus petite
du -sh */ | sort -hr
# Nombre de lignes, mots et octets
wc -l -w -c rapport.txt
# Comparer deux listes préalablement triées
comm -12 <(sort listeA.txt) <(sort listeB.txt)
```

⚠️ Piège : `uniq` ne regroupe que les doublons consécutifs ; trier avant `uniq`.

## head, tail, cat, tee et journaux

| Objectif | Commande |
|---|---|
| Début/fin | `head -n 5 fichier` · `tail -n 20 fichier` · `tail -f journal` |
| Lire/concaténer | `cat fichier` · `cat -n` numéros · `cat -A` invisibles · `tac` ordre inverse |
| Pagination/chaînes | `less` · `more` · `strings -n 8 binaire` |
| Écrire et afficher | `commande | tee fichier` · `tee -a journal` |
| Journaux systemd (hors cours) | `journalctl -n 50` · `-f` · `-u service` |

```bash
# Suivre les 20 dernières lignes en direct
 tail -n 20 -f application.log
# Afficher les cinq premières lignes sans cat inutile
 head -n 5 application.log
# Garder une copie du résultat tout en filtrant l'écran
 ps aux | tee processus.txt | grep -i bash
```

⚠️ Piège : `tail -f` reste actif ; l'arrêter avec `Ctrl+C`. `tee` écrit immédiatement en écrasant, sauf `-a`.

## sed et awk

| Objectif | Commande |
|---|---|
| Remplacer | `sed 's/ancien/nouveau/'` · `/g` global · `/2` 2e occurrence · `/gi` insensible casse |
| Supprimer/extraire lignes | `sed '/motif/d'` · `sed '1d'` · `sed '$d'` · `sed -n '1,5p'` · `sed -n '/motif/p'` |
| Éditer | `sed -i` · `sed -i.bak` sauvegarde · séparateur alternatif `s|a|b|g` |
| Ajouter | `sed '1i\texte'` · `sed '$a\texte'` |
| Champs/format | `awk '{print $1,$4}'` · `awk -F: '{print $1}'` · `awk 'condition {action}'` |

```bash
# Remplacer globalement sans modifier le fichier source
sed 's/ancien/nouveau/g' entree.txt
# Retirer l'en-tête et conserver les lignes 2 à 5
sed '1d' donnees.csv | head -n 4
# Modifier le fichier en gardant une copie .bak
sed -i.bak 's/localhost/serveur/g' config.txt
# Extraire première et quatrième colonne séparées par espaces
awk '{print $1, $4}' donnees.txt
```

⚠️ Piège : `sed -i` modifie le fichier ; commencer par une sortie sans `-i`, ou employer `-i.bak`.

## Redirections et pipelines

| Objectif | Opérateur |
|---|---|
| Sortie standard (1) | `>` écrase · `>>` ajoute |
| Erreurs (2) | `2>` · `2>>` · `2>&1` · `&>` (bash) |
| Entrée (0) | `< fichier` · `<<'EOF'` heredoc · `<<< "chaine"` herestring |
| Ignorer | `> /dev/null` · `2>/dev/null` |
| Chaîner | `cmd1 | cmd2` · `set -o pipefail` |
| Arrière-plan/substitution | `cmd &` · `$(commande)` · `<(commande)` (bash) |

```bash
# Écrire stdout et stderr dans des fichiers séparés
find /etc -name '*.conf' > trouves.txt 2> erreurs.txt
# Capturer les deux flux dans le même fichier
commande > sortie.log 2>&1
# Ajouter les erreurs au journal
commande 2>> erreurs.log
# Envoyer une entrée multiligne
sort <<'FIN'
poire
pomme
banane
FIN
# Vérifier les échecs de toute une chaîne de pipelines
set -o pipefail
commande | grep motif | sort > resultat.txt
```

⚠️ Piège : `> fichier 2>&1` redirige les deux flux vers le fichier ; `2>&1 > fichier` n'a pas le même effet. Sans `pipefail`, le statut du pipeline est celui de sa dernière commande.

## alias et opérateurs de contrôle

| Objectif | Syntaxe |
|---|---|
| Raccourci | `alias ll='ls -la'` · `alias` · `unalias ll` · `unalias -a` |
| Suite inconditionnelle | `cmd1 ; cmd2` |
| Si succès | `cmd1 && cmd2` |
| Si échec | `cmd1 || cmd2` |
| Statut précédent | `$?` (0 = succès) |
| Tâche de fond | `cmd &` · `jobs` · `fg %1` · `bg %1` |
| Continuer ligne | `\` fin de ligne |

```bash
# Définir un alias pour la session
alias ll='ls -lah'
# Enchaîner seulement si chaque étape réussit
mkdir -p sauvegarde && cp fichier.txt sauvegarde/
# Valeur de repli en cas d'échec
cd dossier || { echo 'Impossible d’entrer' >&2; exit 1; }
# Plusieurs commandes exécutées dans l'ordre, quoi qu'il arrive
pwd; date; whoami
```

⚠️ Piège : `cmd1 && cmd2 || cmd3` lance `cmd3` si `cmd2` échoue aussi ; ce n'est pas un vrai `if/else` groupé.

## Archives, compression et dd

| Objectif | Commande |
|---|---|
| tar | `tar -cf a.tar chemin` · `-czf` gzip · `-cjf` bzip2 · `-cJf` xz · `-tf` lister · `tar -x` extraire · `tar -xf a.tar` · `tar -xzf a.tar.gz` · `-C dir` (destination) · `-v` · `--exclude=PATTERN` |
| gzip/bzip2 | `gzip fichier` · `gunzip fichier.gz` · `gzip -k` garde source · `bzip2` · `bunzip2` · `zcat` · `bzcat` |
| zip | `zip -r a.zip dir/` · `zip -9` · `unzip -l` · `unzip -d dir` · `unzip -t` |
| Fractionner | `split -b 1G archive.tar.gz partie-` |
| Image/blocs | `dd if=SOURCE of=CIBLE bs=4M count=N status=progress` |

```bash
# Créer une archive gzip datée du dossier projet
DATE=$(date +%Y%m%d)
tar -czf "projet-$DATE.tar.gz" projet/
# Inspecter une archive avant extraction
 tar -tzf projet.tar.gz | head
# Extraire vers un dossier choisi
mkdir -p restauration && tar -xf projet.tar -C restauration/
# Pour une archive gzip, ajouter z; -C choisit le dossier de destination
tar -xzf projet.tar.gz -C restauration/
# Créer un fichier de 1 Mio de zéros
 dd if=/dev/zero of=test.bin bs=1M count=1 status=progress
```

⚠️ Piège : `dd of=/dev/...` écrase le périphérique ; vérifier deux fois `if`, `of` et le nom du disque. Ne pas lancer sur un matériel réel en examen.

## Liens et inodes

| Objectif | Commande |
|---|---|
| Lien physique | `ln cible lien` |
| Lien symbolique | `ln -s cible lien` · chemin relatif possible |
| Examiner | `ls -li` · `stat fichier` · `file lien` · `df -i` |
| Chercher inode | `find . -inum NUM` |
| Retirer un lien | `rm lien` · `unlink lien` |

```bash
# Créer un lien physique et un lien symbolique
ln original.txt copie-liee.txt
ln -s original.txt raccourci.txt
# Comparer inodes et types
ls -li original.txt copie-liee.txt raccourci.txt
stat original.txt
```

⚠️ Piège : lien symbolique relatif évalué depuis son propre dossier ; supprimer un lien avec `rm lien`, jamais en ajoutant `/`.

## Permissions, chmod, chown et umask

| Objectif | Commande |
|---|---|
| Voir droits | `ls -l` · `ls -ld dossier` |
| chmod symbolique | `chmod u+x` · `g-w` · `o=r` · `a+x` · `u+rw,g+r,o-rwx` |
| chmod octal | `chmod 755` · `644` · `600` · `700` · récursif `-R` |
| Bits spéciaux | SUID `4755`/`u+s` · SGID `2775`/`g+s` · sticky `1777`/`+t` |
| Propriétaire/groupe | `chown user fichier` · `chown user:group` · `chown -R` · `chgrp -R groupe` |
| Référence | `chown --reference=ref cible` · `chgrp --reference=ref cible` |
| Valeurs par défaut | `umask` · `umask 022` · `umask 077` |
| Rechercher risques | `find . -perm -002 -ls` · `-perm -4000` · `-perm -2000` |

```bash
# Rendre le script exécutable par son propriétaire
chmod u+x script.sh
# Droits privés sur un fichier, traversée privée du dossier
chmod 600 secret.txt && chmod 700 prive/
# Changer propriétaire et groupe récursivement (droits admin requis)
sudo chown -R alice:projet partage/
# Reprendre le groupe du fichier de référence
chgrp --reference=reference.txt cible.txt
# Droits en lecture seule pour tout le monde
chmod 444 archive.tar.gz
```

⚠️ Piège : `chmod 777` ouvre tous les droits ; ne pas l'utiliser comme correctif. Pour fichiers/dossiers, `rwx` n'a pas le même effet.

## Utilisateurs, groupes et sudo

| Objectif | Commande |
|---|---|
| Identité/groupes | `whoami` · `id` · `groups user` · `getent passwd user` · `getent group groupe` |
| Sessions | `who` · `w` · `last` |
| Comptes | `adduser user` · `useradd -m -s /bin/bash user` · `useradd -m -c "Nom complet" user` · `passwd user` |
| Modifier | `usermod -l nouveau ancien` · `usermod -c "Nom complet" user` · `-g groupe` · `-aG groupes` · `-d home` · `-s shell` · `-L` · `-U` · `-e date` |
| Supprimer | `userdel user` · `userdel -r user` · Debian: `deluser --remove-home user` |
| Groupes | `groupadd groupe` · `groupmod -n nouveau ancien` · `groupmod -g GID groupe` · `gpasswd -a/-d user groupe` · `groupdel groupe` |
| Informations | `cat /etc/passwd` · `sudo cat /etc/shadow` · `cat /etc/group` |
| Autres | `chsh -s /bin/bash` · `chfn` · `chage -l user` · `chage -M 90 -m 7 -W 7 user` · `chage -d 0 user` · `passwd -S user` · `su - user` · `newgrp groupe` |
| Privilèges | `sudo commande` · `sudo -u user cmd` · `sudo -i` · `sudo -l` · `sudo -l -U user` (droits d’un autre compte) · `sudo -v` · `visudo` · `visudo -c` |
| Créer avec commentaire GECOS | `sudo useradd -m -c "Nom complet" nom` |
| Commentaire GECOS / supprimer (Debian) | `sudo usermod -c "Nom complet" nom` · `sudo deluser --remove-home nom` |

```bash
# Créer un utilisateur avec domicile et shell bash (admin)
sudo useradd -m -s /bin/bash etudiant
# Ajouter un utilisateur à un groupe secondaire sans retirer ses autres groupes
sudo usermod -aG developpeurs etudiant
# Afficher identité et groupes effectifs
id etudiant && groups etudiant
# Modifier sudoers avec le validateur intégré
sudo visudo
```

⚠️ Piège : `usermod -G groupe user` remplace les groupes secondaires ; utiliser `-aG` pour ajouter. N'éditer jamais `/etc/sudoers` directement : `visudo`.

## Processus et ressources

| Objectif | Commande |
|---|---|
| Lister/filtrer | `ps aux` · `ps aux | grep motif` · `top` · `htop` |
| Signaux | `kill PID` · `kill -TERM PID` · `kill -9 PID` · `pkill motif` |
| Tâches shell | `commande &` · `jobs` · `fg %N` · `bg %N` |
| Ressources | `free -h` · `free -m` (MiB) · `df -h` · `df -i` · `du -sh dossier` · `du -sh */` |
| Infos système | `uptime` · `uname -a` · `date` · `cal` · `sleep 2` · `time commande` |
| Services (hors cours) | `systemctl status service` · `start` · `stop` · `restart` |
| Réseau (hors cours) | `ip addr` · `netstat -tuln` |

```bash
# Voir les processus de l'utilisateur courant
ps aux | grep -v grep | grep "$USER"
# Trier les processus par mémoire (%MEM, colonne 4)
ps aux | sort -k4,4nr | head -n 6
# Mesurer la place d'un dossier
 du -sh "$HOME"
```

⚠️ Piège : `kill -9` ne laisse pas au processus le temps de terminer proprement ; tenter TERM d'abord.

## Autres outils du cours

| Objectif | Commande |
|---|---|
| Date | `date` · `date '+%Y-%m-%d %H:%M:%S'` · `date -u` · `date -d @TIMESTAMP` · `date -d yesterday` · `date -d 'next monday'` · `date -d DATE +%s` |
| Calendrier/attente | `cal` · `cal 1 2024` · `cal 2024` · `cal -3` · `cal -h` (selon système) · `sleep 5`/`1m`/`1h`/`1d` · `time commande` · `/usr/bin/time -v commande` |
| Information fichier | `stat` · `file` · `basename chemin` |
| Périphériques/inodes | `df -h` · `df -i` · `tune2fs -l périphérique` |
| Création image | `dd if=/dev/zero of=fichier bs=1M count=1` · `sync` |
| Réseau et téléchargement | `ip addr` · `wget URL` · `curl -O URL` |
| Paquets Debian (hors cours) | `sudo apt update` · `sudo apt upgrade` · `sudo apt install paquet` · `apt search mot` |

```bash
# Générer une date utilisable dans un nom de sauvegarde
date '+%Y%m%d_%H%M%S'
# Vérifier type, métadonnées et taille lisible
file archive.tar.gz && stat archive.tar.gz && du -h archive.tar.gz
```

⚠️ Piège : régler l'horloge (`date -s`) ou modifier des périphériques exige les privilèges et peut perturber le système.

## Administration, comptes et commandes complémentaires

| Objectif | Commande |
|---|---|
| Vérifier disque/montage | `df -h` · `df -i` · `mount` · `mountpoint chemin` · `du -sh` |
| Historique de connexions | `last` · `lastb` · `lastlog` · `who` · `w` |
| Résoudre réseau | `hostname` · `hostname -I` · `ip addr` · `ifconfig` · `ss -tuln` · `netstat -tuln` · `ping -c 4 hôte` |
| Services et logs | `systemctl status|start|stop|restart service` · `journalctl -u service -n 50` · `logrotate -f fichier-config` |
| Comptes/sécurité | `passwd -S user` · `passwd -l/-u user` · `chage -l user` · `lastb` · `pam_tally2 --user user` · `sudo pam_tally2 --user user --reset` (déverrouiller; si disponible) |
| ACL | `getfacl fichier` · `setfacl -m u:user:rw fichier` |
| Attributs | `lsattr fichier` · `chattr +i fichier` · `chattr -i fichier` · `attr -l fichier` · `attr -s nom -V valeur fichier` |
| Comparer/vérifier | `diff fichier1 fichier2` · `diff -r dir1 dir2` · `md5sum fichier` · `sha256sum fichier` · `file fichier` |
| Système/attente | `uname -a` · `hostname` · `timeout 5 commande` · `sleep 2` · `wait` · `seq 1 5` · `yes | head -n 3` · `readlink chemin` |
| FIFO / arborescence | `mkfifo canal` · `tree -L 2 dossier` |
| Paquets selon distribution | `apt search paquet` · `sudo apt install paquet` · `sudo dnf install paquet` · `sudo yum install paquet` · `sudo apt install pv` |
| Autres commandes citées dans le cours | `openssl commande` · `mysql -u utilisateur -p` (client SQL, si installé) · `zgrep motif archive.gz` · `bzgrep motif archive.bz2` · `zless archive.gz` · `bzless archive.bz2` |
| Comptes et groupes Debian | `adduser` · `deluser` · `delgroup` · `newgrp groupe` · `mkhomedir_helper user` · `chpasswd` |
| Accessoires | `clear` · `fortune` · `finger user` · `mail` · `hexdump -C fichier` · `column -t` · `pv` (si installé) · `xargs` |

```bash
# Comparer deux fichiers ou dossiers récursivement
diff -r version1/ version2/
# Calculer / vérifier des sommes de contrôle
md5sum archive.tar.gz; sha256sum archive.tar.gz
# Afficher les connexions réseau à l'écoute
ss -tuln
# Créer un FIFO; les deux côtés doivent être ouverts en parallèle
mkfifo canal
```

⚠️ Piège : `chattr +i`, `setfacl`, gestion réseau et services modifient l'état du système ; privilégier les fichiers d'exercice et les droits nécessaires.

## Scripts Bash modèles complets

Les modèles suivants sont autonomes, adaptables et syntaxiquement vérifiés avec `bash -n`. Remplacer les chemins d'exemple avant usage.

### Arguments, usage, `$0`, `$1`, `$#`, `$@`, `$*`, `$?`, `$$`, codes retour
```bash
#!/bin/bash
# Afficher les arguments et vérifier leur nombre
set -u
usage() { echo "Usage: $0 fichier" >&2; }
if [ "$#" -ne 1 ]; then usage; exit 2; fi
fichier=$1
printf 'Script=%s; nombre=%s; tous=' "$0" "$#"
printf ' <%s>' "$@"
printf '\n'
if [ -r "$fichier" ]; then
  head -n 1 -- "$fichier"
  statut=$?
  exit "$statut"
else
  echo "Erreur: fichier absent ou illisible: $fichier" >&2
  exit 1
fi
```

### `read`, conditions, tests fichier/dossier et comparaisons
```bash
#!/bin/bash
# Vérifier un chemin reçu ou demandé
read -r -p 'Chemin à vérifier: ' cible
if [ -e "$cible" ]; then
  if [ -f "$cible" ]; then echo 'Fichier régulier'; fi
  if [ -d "$cible" ]; then echo 'Dossier'; fi
  [ -r "$cible" ] && echo 'Lisible'
  [ -w "$cible" ] && echo 'Modifiable'
  [ -x "$cible" ] && echo 'Exécutable/traversable'
  [ -s "$cible" ] && echo 'Non vide'
else
  echo 'Introuvable' >&2
fi
texte=${1:-}
if [ -z "$texte" ]; then echo 'argument vide'; elif [ "$texte" = 'ok' ]; then echo 'texte ok'; else echo 'autre texte'; fi
n=${2:-0}
if [ "$n" -eq 0 ]; then echo 'zéro'; elif [ "$n" -gt 0 ]; then echo 'positif'; else echo 'négatif'; fi
```

### Boucles `for`, `while`, `until`, lecture robuste ligne par ligne
```bash
#!/bin/bash
# Parcourir paramètres, compteur, fichier et attente
for element in "$@"; do printf 'Argument: %s\n' "$element"; done
for i in {1..5}; do echo "$i"; done
i=0
while [ "$i" -lt 3 ]; do i=$((i + 1)); done
attente=0
until [ -e "${1:-/chemin/inexistant}" ] || [ "$attente" -ge 3 ]; do echo 'En attente'; sleep 1; attente=$((attente + 1)); done
if [ -n "${2:-}" ] && [ -r "$2" ]; then
  while IFS= read -r ligne || [ -n "$ligne" ]; do printf '%s\n' "$ligne"; done < "$2"
fi
```

### `case`, fonctions et `getopts`
```bash
#!/bin/bash
# Options -f fichier et -v; action via case
usage() { echo "Usage: $0 [-v] -f fichier" >&2; }
verbeux=0
fichier=''
while getopts ':vf:h' opt; do
  case "$opt" in
    v) verbeux=1 ;;
    f) fichier=$OPTARG ;;
    h) usage; exit 0 ;;
    :) echo "Option -$OPTARG requiert une valeur" >&2; usage; exit 2 ;;
    \?) echo "Option inconnue: -$OPTARG" >&2; usage; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
if [ -z "$fichier" ] || [ ! -r "$fichier" ]; then usage; exit 1; fi
compter() { wc -l < "$1"; }
case "$fichier" in
  *.log|*.txt) [ "$verbeux" -eq 1 ] && echo "Lignes: $(compter "$fichier")" >&2; cat -- "$fichier" ;;
  *) echo 'Extension attendue: .log ou .txt' >&2; exit 2 ;;
esac
```

### Erreurs vers stderr, `set -euo pipefail`, trap et statut
```bash
#!/bin/bash
# Gérer les erreurs de commandes et les nettoyages
set -Eeuo pipefail
trap 'code=$?; echo "Erreur ligne $LINENO (code $code)" >&2; exit "$code"' ERR
usage() { echo "Usage: $0 fichier-sortie" >&2; }
[ "$#" -eq 1 ] || { usage; exit 2; }
if ! mkdir -p "$(dirname -- "$1")"; then echo 'Création impossible' >&2; exit 1; fi
printf 'terminé\n' > "$1"
```

### Traiter un journal : filtrer, compter et trier
```bash
#!/bin/bash
# Résumer les lignes ERROR d'un journal
set -o pipefail
if [ "$#" -ne 1 ] || [ ! -r "$1" ]; then echo "Usage: $0 journal-lisible" >&2; exit 2; fi
grep -i 'error' "$1" | awk '{print $1, $2}' | sort | uniq -c | sort -nr
```

### Sauvegarde horodatée avec tar, contrôle et journal
```bash
#!/bin/bash
# Archiver un dossier source dans le dossier de sauvegarde
set -Eeuo pipefail
usage() { echo "Usage: $0 dossier-source dossier-destination" >&2; }
[ "$#" -eq 2 ] || { usage; exit 2; }
src=$1; dest=$2
[ -d "$src" ] || { echo "Source absente: $src" >&2; exit 1; }
mkdir -p -- "$dest"
date_tag=$(date '+%Y%m%d_%H%M%S')
nom=$(basename -- "$src")
archive="$dest/${nom}_${date_tag}.tar.gz"
log="$dest/backup.log"
if tar -czf "$archive" -C "$(dirname -- "$src")" "$nom"; then
  tar -tzf "$archive" >/dev/null
  printf '%s OK %s\n' "$date_tag" "$archive" | tee -a "$log"
else
  printf '%s ECHEC %s\n' "$date_tag" "$src" | tee -a "$log" >&2
  exit 1
fi
```

### Compter lignes, mots, fichiers et occurrences
```bash
#!/bin/bash
# Donner les décomptes d'un fichier et d'un motif littéral
set -u
if [ "$#" -ne 2 ] || [ ! -r "$1" ]; then echo "Usage: $0 fichier motif" >&2; exit 2; fi
fichier=$1; motif=$2
printf 'Lignes: '; wc -l < "$fichier"
printf 'Mots: '; wc -w < "$fichier"
printf 'Occurrences (lignes): '; grep -F -c -- "$motif" "$fichier" || [ "$?" -eq 1 ]
printf 'Fichiers .txt du dossier courant: '
find . -maxdepth 1 -type f -name '*.txt' | wc -l
```

⚠️ Piège : toujours citer `"$@"` pour préserver les arguments séparés ; `"$?"` doit être capturé avant toute autre commande. `set -e` seul a des exceptions : vérifier explicitement les commandes critiques.

## Énoncé commande une ligne

| Énoncé | Commande |
|---|---|
| Afficher le dossier courant | `pwd` |
| Lister aussi les fichiers cachés en format détaillé | `ls -lah` |
| Créer `projet/src` avec les parents | `mkdir -p projet/src` |
| Créer 3 fichiers vides | `touch a.txt b.txt c.txt` |
| Copier récursivement un dossier | `cp -r source/ copie/` |
| Lister les `.txt` sous le dossier courant | `find . -type f -name '*.txt'` |
| Trouver les `.log` sans tenir compte de la casse | `find . -type f -iname '*.log'` |
| Trouver fichiers de plus de 5 Mo | `find . -type f -size +5M -print` |
| Trouver fichiers modifiés depuis 2 jours | `find . -type f -mtime -2 -print` |
| Trouver les lignes ERROR, insensible casse et numérotées | `grep -in 'error' app.log` |
| Compter les lignes correspondant à 404 | `grep -c '404' access.log` |
| Retirer les commentaires commençant par # | `grep -v '^#' config.txt` |
| Extraire les comptes de passwd | `cut -d: -f1 /etc/passwd` |
| Extraire colonnes 1 et 3 d'un CSV | `cut -d, -f1,3 data.csv` |
| Trier les nombres en ordre décroissant | `sort -nr nombres.txt` |
| Compter les lignes uniques | `sort noms.txt | uniq -c` |
| Afficher les 10 plus fréquentes | `sort noms.txt | uniq -c | sort -nr | head -n 10` |
| Compter lignes d'un fichier | `wc -l fichier.txt` |
| Remplacer toutes les occurrences dans la sortie | `sed 's/ancien/nouveau/g' fichier.txt` |
| Supprimer la première ligne | `sed '1d' fichier.txt` |
| Voir les 20 dernières lignes d'un journal | `tail -n 20 app.log` |
| Suivre l'arrivée de nouvelles lignes | `tail -f app.log` |
| Rediriger sortie et erreurs | `commande > sortie.txt 2> erreurs.txt` |
| Ajouter la sortie à un journal | `commande >> journal.log` |
| Exécuter deuxième commande si première réussit | `cmd1 && cmd2` |
| Créer archive gzip datée | `tar -czf "backup-$(date +%Y%m%d).tar.gz" dossier/` |
| Lister le contenu d'un tar.gz | `tar -tzf archive.tar.gz` |
| Rendre un script exécutable | `chmod u+x script.sh` |
| Donner les droits 640 | `chmod 640 fichier` |
| Créer lien symbolique | `ln -s cible lien` |
| Voir propriétaire et groupes | `id utilisateur` |
| Ajouter sans remplacer les groupes | `sudo usermod -aG groupe utilisateur` |
| Trier processus par mémoire | `ps aux | sort -k4,4nr | head -n 6` |
| Dernières erreurs d'un journal | `grep -i 'error' app.log | tail -n 10` |
| Obtenir chaque IP source d'un log tabulé | `cut -f1 access.tsv | sort | uniq -c | sort -nr` |

```bash
# Top cinq codes d'erreur extraits de la deuxième colonne
cut -d' ' -f2 access.log | sort | uniq -c | sort -nr | head -n 5
# Extraire des emails (regex étendue, forme pratique)
grep -Eo '[[:alnum:]._%+-]+@[[:alnum:].-]+\.[[:alpha:]]{2,}' donnees.txt
```

⚠️ Piège : adapter séparateur, colonnes et chemin à l'énoncé ; exécuter d'abord les filtres sans redirection destructive.

## 1. Historique, configuration et découverte

| Objectif | Commande |
|---|---|
| Consulter/effacer l'historique | `history` · `history 10` · `history -c` · `!NUM` · `!!` · `!texte` · `!$` |
| Rechercher une commande dans l'historique | `Ctrl+R` puis motif ; `Esc` annule |
| Distinguer built-in, alias, fonction, exécutable | `type commande` · `type -a commande` · `command -v commande` · `which commande` · `whereis commande` |
| Voir la valeur exportée ou toutes les variables | `printenv` · `printenv HOME` · `env` · `set` · `export -p` |
| Modifier la configuration Bash utilisateur | `nano ~/.bashrc` puis `source ~/.bashrc` ou `. ~/.bashrc` |
| Écrire et recharger alias persistants | `alias ll='ls -lah'` ; `unalias ll` ; mettre dans `~/.bashrc` |
| Étendre le PATH pour cette session | `export PATH="$HOME/bin:$PATH"` |

```bash
# Expansions utiles et variables spéciales
printf 'user=%s home=%s pwd=%s shell=%s\n' "$USER" "$HOME" "$PWD" "$SHELL"
printf 'PS1=%s PATH=%s\n' "$PS1" "$PATH"
nom='Linux Student'
printf 'longueur=%s extrait=%s défaut=%s\n' "${#nom}" "${nom:0:5}" "${NON_DEFINI:-valeur-par-defaut}"
export COURS='bash pratique'
bash -c 'printf "%s\n" "$COURS"'
printf 'status=%s pid-shell=%s pid-dernier-arriere-plan=%s\n' "$?" "$$" "${!:-aucun}"
# Remplacer les raccourcis par les chemins adaptés
```

⚠️ Piège : `nom = valeur` crée une commande erronée ; assigner `nom=valeur`. `set` affiche également les fonctions et peut être très volumineux.

### Raccourcis de ligne de commande

| Action | Touche |
|---|---|
| Début/fin de ligne | `Ctrl+A` · `Ctrl+E` |
| Déplacer d’un mot | `Alt+B` · `Alt+F` |
| Effacer avant/après le curseur | `Ctrl+U` · `Ctrl+K` |
| Effacer le mot précédent / caractère | `Ctrl+W` · `Ctrl+H` |
| Annuler / effacer écran | `Ctrl+_` · `Ctrl+L` |
| Compléter nom/commande | `Tab` · `Tab Tab` pour les choix |

⚠️ Ces raccourcis sont interactifs (Readline), ils ne s’inscrivent pas comme lignes de script.

## 2. Citations, expansions et opérateurs

| Objectif | Commande |
|---|---|
| Protéger espaces et métacaractères | `commande "$fichier avec espaces"` ; apostrophes simples : expansion littérale |
| Afficher échappements ou sans saut de ligne | `echo -e 'ligne1\nligne2'` · `printf '%s\n' "$texte"` · `printf '%s' "$texte"` |
| Lancer en arrière-plan / consulter le job | `commande &` · `jobs -l` · `fg %1` · `bg %1` · `wait` |
| Chaîner selon résultat | `cmd1 && cmd2` · `cmd1 || cmd2` · `cmd1 ; cmd2` |
| Continuer une longue commande | `commande \\` puis ligne suivante (antislash immédiatement avant newline) |

```bash
# Expansion d'accolades, plages et caractères
printf '%s\n' {a..d} {01..05} projet/{src,doc,tests}
# Motifs glob : * (suite), ? (un caractère), [abc], [0-9], [!0-9]
ls -- *.txt fichier?.log image[0-9].png
# Bash extglob; globstar parcourt récursivement (bash)
shopt -s extglob globstar
eval 'printf "%s\\n" !(*.tmp)'  # extglob évalué après activation
# Séquence d'opérateurs ; lire le statut immédiatement
mkdir -p essai && cd essai || exit 1
sleep 30 & pid=$!
printf 'PID fond=%s\n' "$pid"
jobs -l; kill "$pid"; wait "$pid" 2>/dev/null || :
```

⚠️ Piège : le glob `*.txt` est développé par le shell (pas par `grep`) ; si aucune correspondance, Bash laisse souvent le motif littéral.

## 3. Redirections et flux avancés

| Objectif | Commande |
|---|---|
| Ajouter stderr au stdout déjà redirigé | `commande >tout.log 2>&1` ou Bash `commande &>tout.log` |
| Envoyer stdout et stderr à des destinations différentes | `commande >sortie.log 2>erreur.log` |
| Ignorer un flux ou protéger d'un écrasement | `commande >/dev/null 2>&1` · `set -o noclobber` · `>|fichier` |
| Examiner les descripteurs | `ls -l /proc/$$/fd` |
| Fournir texte ici / sous forme d'une ligne | `commande <<'FIN' ... FIN` · `commande <<< "$valeur"` |
| Comparer deux sorties sans fichiers temporaires | `diff <(commande1) <(commande2)` |
| Créer/utiliser un tube nommé | `mkfifo canal` ; terminal 1 `cat canal` ; terminal 2 `printf 'ok\n' > canal` |
| Statuts de toute la pipeline | `set -o pipefail` · `printf '%s\n' "${PIPESTATUS[@]}"` |

```bash
# Créer un fichier par here-document sans expansion des variables
cat > exemple.conf <<'FIN'
mode=exercice
path=/tmp/demo
FIN
# Variante interpolée; le délimiteur final doit être seul sur sa ligne
nom=Sam
cat <<FIN
Bonjour $nom
FIN
# Tee garde le flux à l'écran et l'écrit
printf '%s\n' alpha beta | tee liste.txt | sort
```

⚠️ Piège : `2>&1 >fichier` n'a pas le même ordre que `>fichier 2>&1`. Le heredoc est une entrée, pas une chaîne de caractères citée.

## 4. Globbing, dd et archivage avancé

| Objectif | Commande |
|---|---|
| Créer/extraire tar non compressé | `tar -cvf a.tar dossier/` · `tar -xvf a.tar -C cible/` |
| Créer/lister/extraire gzip | `tar -czvf a.tar.gz dossier/` · `tar -tzvf a.tar.gz` · `tar -xzvf a.tar.gz -C cible/` |
| bzip2/xz | `tar -cjvf a.tar.bz2 dossier/` · `tar -cJvf a.tar.xz dossier/` |
| Exclure motifs ou sélectionner fichiers | `tar --exclude='*.tmp' -czf a.tar.gz dossier/` · `tar -xzf a.tar.gz chemin/dans/archive` |
| Compression simple | `gzip -k fichier` · `gunzip fichier.gz` · `bzip2 -k fichier` · `bunzip2 fichier.bz2` |
| ZIP, inspecter et tester | `zip -r archive.zip dossier/` · `unzip -l archive.zip` · `unzip -t archive.zip` · `unzip -d cible archive.zip` |
| Découper/reconstituer archive | `split -b 100M archive.tar.gz partie-` · `cat partie-* > archive.tar.gz` |
| Images de données de test | `dd if=/dev/zero of=test.bin bs=1M count=10 status=progress` |
| Image aléatoire / forcer écriture | `dd if=/dev/urandom of=aleatoire.bin bs=1K count=5` · `sync` |

```bash
# Examiner une archive avant extraction, puis extraire dans un dossier
 tar -tzf sauvegarde.tar.gz | head
mkdir -p extraction && tar -xzf sauvegarde.tar.gz -C extraction
# Options dd principales : if=input, of=output, bs=bloc, count=blocs
# Exemple sûr : fichier de test, jamais un périphérique supposé
```

```bash
# Autres opérandes dd documentés; sur un fichier de test seulement
 dd if=source.img of=copie.img bs=512 count=10 skip=2 conv=noerror
# Conserver le fichier original avec gzip/bzip2; comparer ZIP avec un niveau choisi
 gzip -k fichier; bzip2 -k fichier; zip -9 -r archive.zip dossier/
# Test rapide avec progression (pv doit être installé)
 tar -cf - dossier/ | pv | gzip > archive.tar.gz
```

⚠️ Piège : `dd of=/dev/sdX` écrase un périphérique ; ne pas exécuter une commande destructive sans identifier explicitement la cible. Tar : `-z` gzip, `-j` bzip2, `-J` xz.

## 5 Filtres texte et expressions régulières options

| Objectif | Commande |
|---|---|
| Filtrer avec grep | `grep -inE 'motif' fichier` · `grep -v` inverse · `-r` récursif · `-w` mot entier · `-F` littéral |
| Montrer contexte grep | `grep -B2 -A3 -C2 motif fichier` · `grep -l motif *.txt` · `grep -L motif *.txt` |
| Regex | `^début` · `fin$` · `.` · `[[:digit:]]` · `[[:space:]]` · `*` · `+`/`?`/`|` avec `grep -E` |
| Extraire colonnes/positions | `cut -c1-8 fichier` · `cut -d: -f1,3 fichier` · `cut -f2 fichier.tsv` |
| Traduire/supprimer/réduire caractères | `tr '[:lower:]' '[:upper:]'` · `tr -d '()'` · `tr -s ' '` · `tr -cd '[:alnum:]\n'` |
| wc | `wc -l` lignes · `-w` mots · `-c` octets · `-m` caractères |
| sort | `sort -r` · `-n` numérique · `-k2,2` champ · `-t,` délimiteur · `-u` uniques · `-f` sans casse |
| uniq | `uniq -c` compte · `-d` doublons · `-u` lignes uniques · `-i` sans casse · `-f N` ignore champs |
| Comparer listes triées | `comm -12 A B` commun · `-23` seulement A · `-13` seulement B |
| sed | `sed 's/a/b/g'` · `-i.bak` en place avec copie · `/motif/d` · `2,5p` avec `-n` · `\|` autre délimiteur |
| awk | `awk -F, '{print $1,$3}' fichier.csv` · `awk 'NR>1'` · `awk '$2>10'` · `awk '{n++} END{print n}'` |
| tee | `commande | tee resultat.txt` · `tee -a journal.log` |

```bash
# grep regex étendue / fixes / contextes
 grep -E '^(ERROR|WARN)[[:space:]]' app.log
 grep -F -n 'a.b' fichier.txt
 grep -C 2 -w 'failed' auth.log
# sed suppressions, impression ciblée et substitutions multiples
sed -n '2,5p' fichier.txt
sed -e 's#http://#https://#g' -e '/^#/d' fichier.txt
# awk séparateur CSV; ignorer en-tête, filtrer valeurs, calculer synthèse
awk -F, 'NR>1 && $3>=50 {print $1, $3}' donnees.csv
# Nettoyage espaces de bord et espaces multiples
sed 's/^[[:space:]]*//; s/[[:space:]]*$//' donnees.txt | tr -s ' '
```

⚠️ Piège : `uniq` ne compare que les lignes adjacentes — utiliser `sort | uniq`. Regex grep basique n'interprète pas `+`, `?`, `|` comme les regex étendues.

## 6 Permissions et recherche find formes avancées

| Objectif | Commande |
|---|---|
| chmod symbolique/numérique | `chmod u+x fichier` · `chmod g-w fichier` · `chmod u=rw,g=r,o= fichier` · `chmod 640 fichier` · `chmod -R mode dossier` |
| Propriétaire/groupe | `chown user fichier` · `chown user:groupe fichier` · `chown -R user:groupe dossier` · `chgrp -R groupe dossier` |
| Bits spéciaux | `chmod 4755 programme` (SUID) · `chmod 2775 partage/` (SGID) · `chmod 1777 tmp/` (sticky) |
| umask et effets | `umask` · `umask 022` · fichiers base 666, dossiers base 777 (bits retirés) |
| find noms/types/tailles/temps | `find chemin -iname '*.txt' -type f -size +10M -mtime -7` |
| find permissions/propriétaires | `find . -perm -4000 -type f` · `-perm -002` · `-user nom` · `-group nom` · `-nouser` · `-nogroup` |
| find temps fin | `-mmin -60` modifié, `-amin +120` accédé, `-ctime -1` métadonnées |
| find opérateurs | `\( A -o B \)` OU · `! A` négation · conditions juxtaposées ET |
| find actions | `-print` · `-delete` · `-exec commande {} \;` · `-exec commande {} +` · `-ok commande {} \;` |
| find contenu/format | `-empty` · `-executable` · `-writable` · `-printf '%p %s bytes\n'` |
| locate indexé | `sudo updatedb` · `locate -i -n 10 motif` · `locate -e motif` |
| Inodes et liens | `ls -li` · `stat fichier` · `find . -inum INODE` · `ln cible lien` · `ln -s cible lien` |

```bash
# Aperçu de recherche avant action destructive
find /tmp -type f -name '*.tmp' -mtime +7 -print
# Confirmer chaque action; -exec + passe plusieurs résultats par appel
find . -type f -name '*.bak' -ok rm -- '{}' \;
find . -type f -name '*.txt' -exec wc -l '{}' +
# Rechercher par UID/GID numérique (exemples du cours)
find / -uid 1000 2>/dev/null
find . -gid 100
# Fichiers sans propriétaire/groupe valide, bits spéciaux, fichier vide
find /home -nouser -o -nogroup
find /usr -type f \( -perm -4000 -o -perm -2000 \) -print
find /tmp -empty -print
# ACL et attributs étendus (hors cours; si outils/système compatibles)
getfacl fichier
setfacl -m u:alice:rw fichier
lsattr fichier
```

⚠️ Piège : les parenthèses de `find` doivent être échappées (`\(`, `\)`); inspecter avec `-print` avant `-delete`. Un dossier nécessite `x` pour la traversée.

## 7. Comptes, groupes et connexion

| Objectif | Commande |
|---|---|
| Examiner les bases locales | `getent passwd user` · `getent group groupe` · `sudo getent shadow user` |
| Champs des fichiers | `/etc/passwd`: login:placeholder:UID:GID:GECOS:home:shell ; `/etc/group`: nom:placeholder:GID:membres |
| Ajouter utilisateur | `sudo adduser nom` (interactif Debian) · `sudo useradd -m -s /bin/bash nom` · `useradd -u UID -g groupe -G groupes -e AAAA-MM-JJ nom` |
| Modifier / supprimer | `usermod -l nouveau ancien` · `-g groupe` · `-aG groupe` · `-d HOME -m` · `-s shell` · `userdel -r nom` |
| Mot de passe / compte | `passwd nom` · `passwd -l nom` · `passwd -u nom` · `passwd -S nom` · `chage -l nom` · `chage -E date nom` |
| Groupes | `groupadd groupe` · `groupadd -g GID groupe` · `groupmod -n nouveau ancien` · `groupdel groupe` · `gpasswd -a user groupe` · `gpasswd -d user groupe` · `newgrp groupe` |
| Changer d'identité | `su - user` · `sudo -u user commande` · `sudo -i` · `sudo -l` · `sudo -v` |
| Visudo / règles | `sudo visudo` · `sudo visudo -c` ; règle type `user ALL=(ALL) /chemin/commande` |
| Sessions et journaux de connexion | `who` · `w` · `id` · `groups user` · `last -n 10` · `lastlog` · `lastb` (si configuré) |

```bash
# Contrôles de compte et login (certains outils nécessitent sudo)
getent passwd "$USER"
id "$USER"; groups "$USER"
getent group sudo
sudo passwd -S "$USER"
sudo chage -l "$USER"
sudo last -n 5
# Ajouter au groupe sans remplacer les groupes secondaires; nouvelle session ensuite
sudo usermod -aG developers "$USER"
```

⚠️ Piège : `usermod -G groupe utilisateur` sans `-a` remplace la liste des groupes secondaires. Vérifier toujours l'identité et le fichier `sudoers` avec `visudo`.

## 8. Processus, système, réseau, journaux et paquets

| Objectif | Commande |
|---|---|
| Processus / signaux | `ps aux` · `ps -ef` · `pgrep -a motif` · `kill -TERM PID` · `pkill motif` · `top` · `jobs` · `wait` |
| Ressources / système | `free -h` · `df -h` · `df -i` · `du -sh dossier` · `uptime` · `uname -a` · `hostname` · `cat /etc/os-release` |
| Adresse et ports | `ip addr show` · `ip route` · `hostname -I` · `ss -tuln` · `ss -tunap` · `ping -c 4 hôte` |
| Connexions anciennes | `netstat -tuln` (si installé) · `ifconfig` (si installé) |
| Services (hors cours) | `systemctl status service` · `systemctl is-active service` · `sudo systemctl start|stop|restart service` |
| Logs système (hors cours selon distribution) | `journalctl -u service -n 50` · `journalctl -p err -b` · `tail -f /var/log/syslog` |
| Programmation périodique (notion cours) | `crontab -e` · `crontab -l` · format `minute heure jour mois jour-semaine commande` |
| Paquets (hors cours, Debian) | `sudo apt update` · `apt search terme` · `sudo apt install paquet` · `apt list --upgradable` |
| Paquets (hors cours, Fedora/RHEL) | `sudo dnf install paquet` · ancien : `sudo yum install paquet` |
| Outils divers du cours | `timeout 5 commande` · `seq 1 5` · `yes | head -n 3` · `readlink chemin` · `diff -r A B` · `md5sum fichier` · `xargs` |

```bash
# Analyse disque, utilisateurs, processus et connexions
ps aux | sort -k3,3nr | head -n 6
free -h; df -h; df -i; uptime
who | wc -l
ss -tuln
# Lister fichiers par taille sans lire la sortie deux fois
find /var -type f -size +100M -exec ls -lh '{}' \; 2>/dev/null
# Réseau et disponibilité; certaines plateformes filtrent les pings
hostname -I
ping -c 4 127.0.0.1
```

⚠️ Piège : `kill` envoie TERM par défaut; ne passer à `-KILL` qu'en dernier recours. Les noms de fichiers journaux et services diffèrent selon la distribution.

## 9 Scripts Bash entrées fonctions tests et erreurs

| Objectif | Syntaxe pratique |
|---|---|
| Lire une valeur / mot de passe | `read -r -p 'Nom: ' nom` · `read -r -s -p 'Secret: ' secret` |
| Arguments et paramètres spéciaux | `$0` script · `$1...` positions · `$#` nombre · `"$@"` arguments séparés · `"$*"` une chaîne · `$?` statut · `$$` PID shell · `$!` dernier job fond |
| Décaler les arguments | `shift` · `shift N` |
| Tests de fichiers | `-e` existe · `-f` régulier · `-d` dossier · `-L` lien · `-r/-w/-x` accès · `-s` non vide |
| Tests texte / nombres | `-z` vide · `-n` non vide · `=`/`!=` · `-eq -ne -gt -ge -lt -le` |
| Conditions | `if ...; then ...; elif ...; then ...; else ...; fi` · `[[ ... ]]` Bash |
| Booléens | `[ A ] && [ B ]` · `[ A ] || [ B ]` · `! commande` · `[[ $nom == *.txt ]]` |
| Boucles et contrôle | `for x in ...; do ...; done` · `while ...` · `until ...` · `break` · `continue` |
| Fonctions et portée | `fonction() { local x=...; ...; return 0; }` · `fonction arg` |
| Sélection/options | `case "$x" in motif) ... ;; *) ... ;; esac` · `getopts ':hf:' opt` puis `shift "$((OPTIND-1))"` |
| Calcul et sortie | `n=$((n + 1))` · `exit 0` · `return 1` |

```bash
#!/usr/bin/env bash
# Modèle : lecture sûre, [[ ]], fonction, case, retour d'erreur
set -u
usage() { printf 'Usage: %s fichier\n' "$0" >&2; }
traiter() {
  local fichier=$1
  [[ -r $fichier ]] || { printf 'Illisible: %s\n' "$fichier" >&2; return 1; }
  while IFS= read -r ligne || [[ -n $ligne ]]; do
    [[ $ligne == \#* || -z $ligne ]] && continue
    printf '%s\n' "$ligne"
  done < "$fichier"
}
[[ $# -eq 1 ]] || { usage; exit 2; }
case $1 in *.txt|*.log) traiter "$1" ;; *) usage; exit 2 ;; esac
```

```bash
#!/usr/bin/env bash
# Options -h et -f FICHIER avec getopts
while getopts ':hf:' opt; do
  case $opt in
    h) echo "Usage: $0 [-h] -f fichier"; exit 0 ;;
    f) fichier=$OPTARG ;;
    :) echo "Valeur requise pour -$OPTARG" >&2; exit 2 ;;
    \?) echo "Option inconnue: -$OPTARG" >&2; exit 2 ;;
  esac
done
shift "$((OPTIND - 1))"
[[ -n ${fichier:-} && -f $fichier ]] || exit 1
```

⚠️ Piège : préférer `"$@"` et `read -r`; `[ ]` nécessite des espaces; `[[ ]]` est une syntaxe Bash non POSIX. `local` s'emploie dans une fonction.

## Compléments de couverture pratique du cours

Cette annexe rassemble les syntaxes réellement montrées dans les exemples détaillés et les labs du cours qui ne tenaient pas dans les tableaux précédents. Les noms et valeurs d'exemple sont à adapter; les commandes d'administration sont à tester uniquement sur une machine d'exercice.

### Commandes, variantes et options complémentaires

| Objectif | Commande / options vues dans le cours |
|---|---|
| Affichage et édition de fichiers | `cat -s` (réduire les lignes vides répétées) · `echo -n` (sans saut de ligne) · `printf` · `clear` · `nano` · `strings -n N` |
| Copie et liste | `cp -p` (préserver attributs) · `cp -l` (lien physique) · `cp -r` · `cp -i` · `cp -v` · `ls -CF` · `ls -n` · `ls -Z` · `ls -li` · `ls -ld` |
| Alias et découverte | `alias` (liste) · `unalias nom` · `unalias -a` · `type -a nom` · `command -v nom` · `which nom` · `whereis nom` · `\ls` (contourner un alias) |
| Dates et attente | `date -u` · `date -d @EPOCH` · `date -d 'yesterday'` · `date -d 'next monday'` · `date -d DATE +%s` · `cal -3` · `sleep 2` · `time commande` · `/usr/bin/time -v commande` |
| Utilisateurs/groupes (options du cours) | `useradd -m -u UID -g GROUPE` · `-G GROUPES` · `-r` · `-e DATE` · `-c GECOS` · `usermod -l` · `-c` · `-g` · `-aG` · `-G` (remplace) · `-d HOME -m` · `-s` · `-L` · `-U` · `userdel -r` · `userdel -r -f` |
| Mots de passe et groupes | `passwd -e` · `-l` · `-u` · `-S` · `chage -M JOURS -m JOURS -W JOURS` · `chage -d 0` · `groupadd -g GID` · `groupadd -r` · `groupmod -g` · `gpasswd -a/-d` · `gpasswd -A` · `newgrp` |
| Privilèges | `sudo -s` (shell, environnement différent de `sudo -i`) · `sudo -l -U USER` · `sudo -u USER commande` · `sudo !!` (réexécuter la dernière commande avec sudo, vérifier avant) · `visudo -c` |
| Archives et compression | `tar -cvf` · `-czf` · `-cjf` · `-cJf` · `-tf` · `-tzf` · `-xvf` · `-xzf` · `-C DIR` · `--exclude=GLOB` · `zip -r` · `zip -9` · `unzip -l/-t/-d` · `gzip -k` · `gunzip -k` · `bzip2 -k` · `bunzip2` · `zcat/zgrep/zless` · `bzcat/bzgrep/bzless` |
| Fractionner et synchroniser | `split -b TAILLE archive prefixe` · `cat prefixe* > archive` · `sync` après opérations d'écriture (notamment images) |
| `dd` — opérandes montrés | `if=SOURCE` · `of=CIBLE` · `bs=TAILLE` · `count=N` · `skip=N` · `conv=noerror` · `iflag=direct` · `oflag=direct` · `status=progress`; sources d'exemple `/dev/zero`, `/dev/urandom`; cible `/dev/null` pour test de lecture seulement |
| Stockage, liens, recherche | `df -h/-i` · `du -sh` · `mount` · `tune2fs -l PÉRIPHÉRIQUE` · `stat -c %i fichier` · `readlink chemin` · `find ... -maxdepth N` · `find ... -perm MODE` · `find ... -exec commande {} \;` ou `{}` `+` |
| Textes et filtres | `grep -e motif1 -e motif2` · `grep -E/-F/-i/-n/-o/-v/-w/-r/-l/-L/-c/-A/-B/-C` · `cut -c LISTE` · `tr -d/-s/-c` · `sort -t DELIM -k N -n/-r/-u/-h/-i` · `uniq -c/-d/-u/-i/-f N` · `comm -12/-23/-13` · `sed -i/-i.bak/-n/-e` |
| Réseau, services et journaux du cours | `hostname` · `ip addr` · `ping -c N hôte` · `ss -tuln` · `ifconfig`/`netstat -tuln` si installés · `systemctl status/start/stop/restart` · `journalctl -u SERVICE -n N` · `crontab -e/-l` |
| Outils divers réellement montrés | `seq DÉBUT FIN` · `yes | head -n N` · `mkfifo NOM` · `diff -r A B` · `md5sum FICHIER` · `xargs` · `pv` (si installé) · `mail` · `mysql -u USER -p BASE` (client SQL, si installé) |

⚠️ Le cours contient aussi des exemples non portables (`pam_tally2`, `tune2fs`, `ifconfig`, certains formats GNU `date`) ou propres à une distribution. Vérifier la page man locale et ne jamais utiliser `dd` vers un disque réel dans un exercice.

### Bash : syntaxes et expansions à connaître

| Besoin | Forme |
|---|---|
| Paramètres de script | `$0` nom du script · `$1…$9` positions · `$#` nombre · `"$@"` arguments distincts · `"$*"` chaîne · `shift` · `OPTARG` / `OPTIND` avec `getopts` |
| Statuts/processus | `$?` dernier statut · `$$` PID du shell · `$!` PID du dernier job de fond · `${PIPESTATUS[@]}` statuts de chaque commande du pipeline · `$LINENO` ligne courante · `$EUID` UID effectif · `$0`…`$9` positions |
| Expansion de paramètres | `${v:-defaut}` valeur de repli · `${v:=defaut}` affecte le défaut · `${#v}` longueur · `${v:debut:longueur}` sous-chaîne · `${v##*:}` suffixe après le dernier `:` · `${v%%:*}` préfixe avant le premier `:` |
| Tableaux Bash | `a=(un deux)` · `${a[@]}` éléments séparés · `${a[*]}` expansion groupée · `${#a[@]}` nombre d'éléments · `for x in "${a[@]}"; do ...; done` |
| Statuts logiques | `true` (succès, code 0) · `false` (échec, code 1) · `:` (commande vide, succès) |
| Tests | `[ -e chemin ]` existe · `-f` fichier régulier · `-d` dossier · `-L` lien · `-r/-w/-x` accès · `-s` non vide · `-z/-n` chaîne vide/non vide · `=`, `!=` chaînes · `-eq/-ne/-gt/-ge/-lt/-le` nombres · `-nt/-ot/-ef` dates/identité de fichiers |
| Comparaisons Bash | `[[ $x == motif ]]` · `[[ $x =~ regex ]]` · `[[ A && B ]]` · `[[ A || B ]]` · `! commande` · `[ A ] && [ B ]` |
| Structures | `if/then/elif/else/fi` · `for/in/do/done` · `while` · `until` · `case/in/;;/esac` · fonctions `nom() { ...; }` · `local` · `return` · `exit` · `break` · `continue` |
| Entrées et options | `read -r` (ne traite pas les antislashs) · `read -p invite` · `read -s` (secret) · `getopts ':hf:' opt` · `shift $((OPTIND-1))` |
| Expressions et contrôle | `$(commande)` substitution · `$((calcul))` arithmétique · `{a,b}` et `{1..N}` accolades · `* ? [abc] [!0-9]` glob · `shopt -s extglob/globstar` · `cmd1; cmd2` · `&&` · `||` · `&` · `|` |
| Redirections | `<` stdin · `>` écrase stdout · `>>` ajoute · `2>`/`2>>` stderr · `2>&1` · `&>` Bash · `<<'FIN'` heredoc littéral · `<<FIN` interpolé · `<<< "$v"` here-string · `>(commande)` / `<(commande)` substitution de processus · `\` continuation de ligne |
| Options de robustesse | `set -o pipefail` · `set -e` · `set -u` · `set -Eeuo pipefail` · `trap ... ERR` · `IFS= read -r ligne` |

### Fichiers et chemins récurrents dans les exercices

| Chemin | Usage / prudence |
|---|---|
| `/`, `/home/USER`, `~`, `/root` | racine, domicile standard, expansion du home, home root |
| `/bin`, `/usr/bin`, `/usr/local/bin`, `/usr/sbin`, `/usr/local/sbin` | exécutables selon distribution; `PATH` détermine la recherche |
| `/etc/passwd`, `/etc/group`, `/etc/shadow`, `/etc/sudoers`, `/etc/sudoers.d/` | comptes/groupes et sudo; shadow/sudoers protégés, éditer sudoers via `visudo` |
| `/etc/profile`, `/etc/bash.bashrc`, `~/.bashrc`, `~/.bash_profile`, `~/.profile`, `~/.bash_history`, `/etc/shells` | configuration, historique et shells autorisés |
| `/etc/os-release`, `/etc/hostname`, `/etc/hosts`, `/etc/ssh/sshd_config`, `/etc/pam.d/` | identification système et configuration réseau/authentification |
| `/dev/null`, `/dev/zero`, `/dev/urandom`, `/dev/pts/0`, `/dev/sdX` | poubelle, zéros, aléatoire, terminal pseudo-TTY, périphérique (ne jamais supposer le nom d'un disque) |
| `/proc/$$/fd`, `/proc/loadavg`, `/proc/stat` | descripteurs du shell, charge et statistiques noyau (pseudo-fichiers) |
| `/tmp`, `/var/tmp`, `/var/log/`, `/var/mail/`, `/var/spool/cron/`, `/var/www/`, `/usr/share/` | temporaires, logs, courrier, cron, contenu web, données partagées; chemins de logs varient selon distribution |

## 10. Théorie du cours sans procédure pratique

- Système d'exploitation vs noyau; historique Unix, GNU/GPL, MINIX, naissance de Linux; familles de distributions et usages : repères de contexte du cours, sans commande d'examen à intégrer.
- Terminal/TTY/console/shell et hiérarchie FHS : commandes de navigation et chemins usuels présents en [Navigation](#navigation).
- Questions de quiz à choix ou parcours de chemins : objectifs révisés par `pwd`, `cd`, chemins absolus/relatifs; les énoncés/réponses répétitifs ne sont pas reproduits.

⚠️ Omission délibérée : théorie historique/licences et corrigés exhaustifs de quiz, car le livrable demandé reste un aide-mémoire pratique « commandes/scripts uniquement ».

## Fiche de révision par objectif

| Objectif | Raccourci à mémoriser |
|---|---|
| Se repérer | `pwd`, `cd`, `ls -lah` |
| Agir sur fichiers | `touch`, `mkdir -p`, `cp -r`, `mv`, `rm -i` |
| Rechercher | `find ... -type f -name` ; `grep -in` |
| Extraire/nettoyer | `cut -d... -f...` ; `tr` ; `sed` ; `awk` |
| Résumer | `sort | uniq -c | sort -nr` ; `wc -l` |
| Lire rapidement | `head -n N`, `tail -n N`, `tail -f` |
| Chaîner/sauver | `|`, `>`, `>>`, `2>`, `tee` |
| Contrôler | `&&`, `||`, `;`, `$?` |
| Archiver | `tar -czf`, `tar -tzf`, `tar -xzf` |
| Sécuriser | `chmod 644/755/600`, `chown`, `umask` |
| Script | `#!/bin/bash`, guillemets, usage, tests, codes retour |
| Admin | `id`, `groups`, `useradd`, `usermod -aG`, `sudo`, `visudo` |

⚠️ Piège : entraîner la saisie exacte (guillemets, espaces, `;`, accolades, `$`, échappement de `find -exec`) plutôt que réciter la théorie.

## Checklist de couverture du cours

Chaque ligne renvoie à un contenu effectivement présent dans la section indiquée; les éléments de théorie non procédurale sont signalés séparément.

| Notion extraite du cours | Section intégrée |
|---|---|
| Unix/Linux, noyau, GNU/GPL, MINIX, distributions, usages | [Théorie (repères seulement)](#10-théorie-du-cours-sans-procédure-pratique) |
| TTY, console, shell, utilisateurs root/standard | [Navigation](#navigation), [Comptes](#7-comptes-groupes-et-connexion) |
| FHS, chemins absolus/relatifs, home, `/etc`, `/var`, `/tmp`, `/usr`, `/proc` | [Navigation](#navigation), [Théorie](#10-théorie-du-cours-sans-procédure-pratique) |
| `pwd`, `cd`, `cd -`, `ls -la/-h`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `rmdir` | [Navigation](#navigation), [Fichiers et aide](#fichiers-et-aide) |
| `man`, `--help`, `wget`, `curl`, éditeurs | [Fichiers et aide](#fichiers-et-aide) |
| `$HOME`, `$USER`, `$PWD`, `$PATH`, `$PS1`, `$SHELL`; `env`, `set`, `export` | [Variables](#variables-et-environnement), [Historique/config](#1-historique-configuration-et-découverte) |
| variables locales/exportées, longueur, substring, défaut | [Historique/config](#1-historique-configuration-et-découverte), [Scripts](#scripts-bash-modèles-complets) |
| historique `history`, `!!`, `!N`, `!prefix`, `!$`, `Ctrl+R`; édition interactive | [Historique/config](#1-historique-configuration-et-découverte) |
| édition de ligne `Ctrl+A/E/U/K/W`, `Alt+B/F`, `Ctrl+L`, complétion Tab | [Historique/config](#1-historique-configuration-et-découverte) |
| PATH, `which`, `whereis`, `type`, `command -v`, `.bashrc`, alias persistants | [Historique/config](#1-historique-configuration-et-découverte), [Variables](#variables-et-environnement) |
| stdout/stderr/stdin, descripteurs 0/1/2, `>`, `>>`, `2>`, `2>&1`, `/dev/null` | [Redirections](#3-redirections-et-flux-avancés), [Pipelines](#redirections-et-pipelines) |
| here-doc `<<`, here-string `<<<`, substitutions processus, FIFO, `tee` | [Redirections](#3-redirections-et-flux-avancés) |
| quotes, échappement, `echo -e`, `printf`, continuation `\` | [Citations](#2-citations-expansions-et-opérateurs) |
| `;`, `&&`, `||`, `&`, `$?`, `jobs`, `fg`, `bg`, `wait`, `$!` | [Citations](#2-citations-expansions-et-opérateurs) |
| glob `* ? [] [!]`, accolades/plages, extglob, globstar | [Globbing](#globbing-et-expansion), [Globbing avancé](#4-globbing-dd-et-archivage-avancé) |
| `dd` options `if/of/bs/count/status`, `/dev/zero`, `/dev/urandom`, `sync` | [Archives/dd](#4-globbing-dd-et-archivage-avancé) |
| tar `c/x/t/f/v/z/j/J/C`, extractions `-x`, `-xf`, `-xzf`, exclusions, split, gzip/bzip2, zip/unzip | [Archives](#4-globbing-dd-et-archivage-avancé) |
| liens physiques/symboliques, limites, inode, `stat`, `df -i` | [Liens](#liens-et-inodes), [Permissions/find](#6-permissions-et-recherche-find-formes-avancées) |
| `cat`, `tac`, `head`, `tail -f`, `less`, `strings`, `tee` | [Journaux et lecture](#head-tail-cat-tee-et-journaux) |
| `grep` `-i -n -c -l -L -v -r -E -F -w -q -A/-B/-C --color`, `egrep`, `fgrep` | [grep/options](#5-filtres-texte-et-expressions-régulières-options) — intégré |
| `free -m`, `sha256sum`, `pam_tally2 --reset` | [Processus](#8-processus-système-réseau-journaux-et-paquets), [Autres outils](#administration-comptes-et-commandes-complémentaires) — options et disponibilité signalées |
| Extraction `tar -x`, `-xf`, `-xzf`, `-C` | [Archives](#archives-compression-et-dd), [Archivage avancé](#4-globbing-dd-et-archivage-avancé) |
| regex `^ $ . [] [:class:] * + ? |`, expressions étendues | [grep/options](#5-filtres-texte-et-expressions-régulières-options) |
| `cut -c/-d/-f` et plages, `tr` traduction/suppression/squeeze | [Filtres/options](#5-filtres-texte-et-expressions-régulières-options) — intégré |
| `wc -l/-w/-c/-m`, `sort -r/-n/-k/-t/-u/-f/-h`, `uniq -c/-d/-u/-i/-f` | [Filtres/options](#5-filtres-texte-et-expressions-régulières-options) — intégré |
| `comm -12/-23/-13`, séd avec `s`, `g`, `d`, `p`, `-n`, `-i` | [Filtres/options](#5-filtres-texte-et-expressions-régulières-options) |
| awk `-F`, `$1`, `NR`, conditions, `END` et pipelines | [Filtres/options](#5-filtres-texte-et-expressions-régulières-options) |
| scripts, shebang Bash/sh/env, commentaires multilignes, chmod, exécution/PATH | [Scripts](#scripts-bash-modèles-complets), [Fichiers](#fichiers-et-aide) — modèles synthétiques |
| variables, arithmétique `$(( ))`, substitution `$( )`, guillemets | [Scripts](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| paramètres `$0`, `$1`, `$@`, `$*`, `$#`, `$?`, `$$`, `$!`, `shift` | [Scripts](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| `read`, saisie silencieuse, fonctions, `local`, `return`, `exit` | [Scripts](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| `[ ]`, `[[ ]]`, tests fichiers/chaînes/nombres, `if/elif/else`, AND/OR avec `[ A ] && [ B ]` / `[ A ] || [ B ]` | [Scripts](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| `for`, `while`, `until`, `break`, `continue`, `case`, `getopts`, `OPTIND`, `OPTARG` | [Scripts](#9-scripts-bash-entrées-fonctions-tests-et-erreurs) |
| `set -e/-u/-o pipefail`, trap, stderr, statuts | [Scripts](#scripts-bash-modèles-complets), [Redirections](#3-redirections-et-flux-avancés) |
| `/etc/passwd`, `/etc/shadow`, `/etc/group`, `/etc/sudoers`, fichiers PAM, `/etc/shells`, UID/GID, GECOS | [Comptes](#7-comptes-groupes-et-connexion) — fichiers, commandes et précautions |
| `useradd -c`, `usermod -c`, `useradd`, `adduser`, `usermod -aG`, `userdel -r`, `deluser --remove-home`, `passwd`, `chage` | [Comptes](#7-comptes-groupes-et-connexion) — intégré |
| `groupadd`, `groupmod`, `groupdel`, `gpasswd`, `newgrp` | [Comptes](#7-comptes-groupes-et-connexion) |
| `sudo`, `su -`, `sudo -i/-u/-l/-l -U/-v`, `visudo` | [Comptes](#7-comptes-groupes-et-connexion) — intégré |
| bits rwx, `chmod` symbolique/octal, `chown`, `chgrp --reference`, SUID/SGID/sticky | [Permissions](#6-permissions-et-recherche-find-formes-avancées), [Permissions de base](#permissions-chmod-chown-et-umask) |
| umask, valeurs 022/002/077, héritage SGID | [Permissions](#6-permissions-et-recherche-find-formes-avancées) |
| find noms/types/tailles/temps/droits, `-user`/`-uid`, `-group`/`-gid`, `-nouser`/`-nogroup`, `-exec`, `-ok`, opérateurs | [find/options](#6-permissions-et-recherche-find-formes-avancées) — intégré |
| `locate`, `updatedb`, `date` (formats, UTC, timestamp), `cal`, `sleep`, `time` | [Autres outils](#autres-outils-du-cours) — commandes et options principales |
| processus, mémoire, disque, uptime, kernel/OS, services | [Processus](#8-processus-système-réseau-journaux-et-paquets) |
| réseau: `ip`, `ss`, `ping`, `hostname`, `ifconfig`, `netstat` | [Processus/réseau](#8-processus-système-réseau-journaux-et-paquets) |
| journaux, last/login, cron, paquets et surveillance | [Processus/journaux](#8-processus-système-réseau-journaux-et-paquets) |
| Labs : navigation, filtrage, archive, comptes, permissions, audit, dashboard | [Sections pratiques ci-dessus](#sommaire); commandes illustrées dans les sections correspondantes |
| Variantes de commandes, options, syntaxes Bash détaillées et fichiers spéciaux du cours | [Compléments de couverture pratique](#compléments-de-couverture-pratique-du-cours) et sections pratiques correspondantes |
| Corrigés répétitifs de quiz et théorie historique détaillée | [Omis délibérément](#10-théorie-du-cours-sans-procédure-pratique) |

**Hors cours signalés** : ACL/attributs étendus, `systemctl`/`journalctl` (dans le contexte du support c'est utilisé au chapitre 11), réseau additionnel et commandes paquets. Ces ajouts sont identifiés dans leurs tableaux et ne sont pas comptés comme notions manquantes du cours.

⚠️ Certaines commandes d'administration sont dangereuses ou dépendantes de la distribution; les exemples indiquent les précautions et doivent être exécutés dans un environnement autorisé.

