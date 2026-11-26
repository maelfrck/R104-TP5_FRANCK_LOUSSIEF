#!/usr/bin/env bash
# Verifier une adresse IPv4
read -r -p "Saisir une adresse IPv4 : " IPv4
octet='(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9][0-9]|[0-9])'
regex="^(${octet}\.){3}${octet}"'$'

if printf '%s\n' "$IPv4" | grep -Eq "$regex"
then
    echo "Conforme: adresse IPv4 valide"
else
    echo "Non conforme: adresse IPv4 invalide"
fi