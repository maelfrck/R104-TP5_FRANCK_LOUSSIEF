#!/usr/bin/env bash
# Lancer depuis le dossier R104_TP5
mkdir -p preuves
systeme=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d '=' -f 2- | sed 's/"//g')
LC_ALL=C lscpu > preuves/cpu_brut.txt
cpu=$(grep '^Model name:' preuves/cpu_brut.txt | cut -d ':' -f 2- | sed 's/^[[:space:]]*//')
rapport="preuves/fiche_systeme.txt"
echo "FICHE SYSTEME" > "$rapport"
echo "Systeme : $systeme" >> "$rapport"
echo "Processeur : $cpu" >> "$rapport"
echo "Dossier de travail : $(pwd)" >> "$rapport"
echo "Memoire en Mio :" >> "$rapport"
LC_ALL=C free -m >> "$rapport"
echo "Espace du systeme de fichiers courant :" >> "$rapport"
LC_ALL=C df -h . >> "$rapport"
echo "Rapport enregistre dans $rapport"