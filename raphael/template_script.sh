#!/bin/bash
# ==========================================================
# MODELE SCRIPT EXAMEN LINUX (30% de la note)
# Pense-bête :
#   1. chmod +x monscript.sh  puis  ./monscript.sh
#   2. Toujours utiliser $HOME dans les chemins
#   3. Utiliser les textes EXACTS d'erreur/confirmation
#   4. Ne pas sur-compliquer (if [ "$#" -gt 1 ] + case "$1")
#
# RAPPELS RAPIDES :
#   Tests fichiers : [ -f "$f" ] [ -d "$d" ] [ -e "$p" ] [ -w "$f" ] [ -x "$f" ] [ ! -f "$f" ]
#   Tests nombres  : -eq -ne -lt -gt -le -ge
#   Tests texte    : [ "$a" = "$b" ] [ -z "$var" ]
#   Variables      : $1 $2 (args), $# (nb), $? (code retour), $HOME, $USER, $PWD
#   Mot de passe   : read -sp "Password: " pass && echo ""
#   Calculs/Boucle : (( sum = a + b ))  |  for f in *.txt; do echo "$f"; done
# ==========================================================

LOG="$HOME/exam/visitors.log"

# 1. Vérifier s'il y a trop d'arguments (> 1)
if [ "$#" -gt 1 ]; then
    echo "Error: too many arguments."
    exit 1
fi

# 2. Gérer les 3 flux + option inconnue
case "$1" in
    "")
        read -p "Champ 1: " var1
        read -p "Champ 2: " var2
        read -p "Champ 3: " var3
        echo "$var1;$var2;$var3;$(date +%Y-%m-%d)" >> "$LOG"
        ;;
    -s)
        read -p "Critere: " critere
        grep "$critere" "$LOG"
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
