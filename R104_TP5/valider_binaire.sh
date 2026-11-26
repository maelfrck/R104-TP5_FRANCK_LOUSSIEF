#!/usr/bin/env bash
# Verifier une saisie de huit bits
read -r -p "Saisir exactement huit bits : " bits
regex='^[01]{8}$'

if printf '%s\n' "$bits" | grep -Eq "$regex"
then
    echo "Conforme: huit bits"
else
    echo "Non conforme: huit caracteres 0 ou 1 attendus"
fi