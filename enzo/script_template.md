# Template de script Bash pour l'examen

```bash
#!/bin/bash

# 1. Configuration (adapter le nom du fichier cible)
DATA_FILE="$HOME/data.log"

# 2. Vérification du nombre d'arguments (max 1 option)
if [ $# -gt 1 ]; then
    echo "Error: too many arguments."
    exit 1
fi

# 3. Gestion des options
case "$1" in
    -s)
        # Mode recherche
        read -p "Search term: " query
        if [ -f "$DATA_FILE" ]; then
            grep "$query" "$DATA_FILE"
            # Pour cibler une colonne précise (ex: 3e colonne séparée par ;) :
            # grep "^[^;]*;[^;]*;$query;" "$DATA_FILE"
        else
            echo "File not found."
        fi
        ;;
    -c)
        # Mode suppression / vidage
        > "$DATA_FILE"
        echo "File cleared."
        ;;
    "")
        # Mode par défaut (sans option) : saisie et ajout
        read -p "Field 1: " field1
        read -p "Field 2: " field2
        read -p "Field 3: " field3
        
        # Écriture formatée avec date du jour
        echo "$field1;$field2;$field3;$(date '+%Y-%m-%d')" >> "$DATA_FILE"
        ;;
    *)
        # Option invalide
        echo "Invalid option. Usage: $0 [-s | -c]"
        exit 1
        ;;
esac
```

## Explications du fonctionnement

Ce script est un programme interactif en ligne de commande qui permet de gérer un fichier texte (comme un carnet d'adresses, un registre de visiteurs ou un inventaire) selon l'option qu'on lui passe au lancement.

Voici son fonctionnement étape par étape :

### 1. Préparation et sécurité

* `DATA_FILE="$HOME/data.log"` : Définit le chemin du fichier où les données seront stockées (dans le répertoire personnel de l'utilisateur).
* `if [ $# -gt 1 ]; then ...` : `$#` représente le nombre d'arguments passés au script. Si l'utilisateur tape plus d'un argument (ex: `./script.sh -s -c`), le script affiche une erreur et s'arrête immédiatement (`exit 1`).

### 2. Le menu d'actions (`case "$1" in`)

`$1` représente le premier mot tapé après le nom du script. Le bloc `case` agit comme un aiguillage avec 4 scénarios possibles :

* **Scénario A : `./script.sh -s` (Mode Recherche)**
  * `read -p` demande un mot-clé à l'utilisateur et le stocke dans la variable `query`.
  * `if [ -f "$DATA_FILE" ]` vérifie que le fichier existe bien avant de chercher dedans. * `grep` affiche toutes les lignes du fichier qui contiennent ce mot-clé. *(La ligne commentée avec `#` est une variante avancée pour ne chercher que dans la 3ᵉ colonne d'un fichier CSV).*  * **Scénario B : `./script.sh -c` (Mode Nettoyage / Clear)** * `> "$DATA_FILE"` est une astuce Linux qui redirige "rien" vers le fichier, ce qui a pour effet de vider intégralement son contenu sans supprimer le fichier lui-même.

* **Scénario C : `./script.sh` sans option `""` (Mode Ajout par défaut)**
  * Pose trois questions successives à l'utilisateur (`Field 1`, `Field 2`, `Field 3`).
  * `$(date '+\%Y-\%m-\%d')` récupère automatiquement la date du jour au format `AAAA-MM-JJ`. * `echo "..." >> "$DATA_FILE"` assemble les réponses séparées par des points-virgules `;` et les ajoute à la fin du fichier (le double chevron `>>` ajoute sans écraser les anciennes lignes).

* **Scénario D : `./script.sh -nimportequoi` (`*`)**
  * Si l'option tapée ne correspond à rien de connu, le script affiche le mode d'emploi (`Usage: ...`) et quitte avec une erreur (`exit 1`).

