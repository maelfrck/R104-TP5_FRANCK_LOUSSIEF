#!/usr/bin/env bash
# Verifier une saisie mac
read -r -p "Saisir une adresse mac : " mac
regex='^([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}$'

if printf '%s\n' "$mac" | grep -Eq "$regex"
then
    echo "Conforme: adresse mac valide"
else
    echo "Non conforme: FORMAT AA:BB:CC:DD:EE:FF attendu"
fi