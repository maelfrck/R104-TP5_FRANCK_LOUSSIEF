# TP5 Bash
Noms : Maël Franck & Melvil Loussief
Groupe : 
Compte GitHub utilise : maelfrck
URL du depot du binome : https://github.com/maelfrck/R104-TP5_FRANCK_LOUSSIEF

## 01 Environnement
Distribution, version et chemin de travail : Debian GNU/Linux 12 (VERSION_ID="12"), `/workspaces/R104-TP5_FRANCK_LOUSSIEF/R104_TP5`

Q1.
* Distribution : Debian GNU/Linux 12 (`VERSION_ID="12"`)
* Chemin de travail : `/workspaces/R104-TP5_FRANCK_LOUSSIEF/R104_TP5`
* Différence : Le dépôt GitHub conserve les versions envoyées du projet (sauvegarde distante via `git push`), alors que le Codespace est la machine virtuelle (conteneur Debian 12) fournissant l'éditeur et le terminal pour exécuter et tester les scripts.

## 02 Premier script
Q2.
* Shebang (`#!/usr/bin/env bash`) : Indique au système quel interpréteur (Bash) utiliser pour exécuter le script lors d'un lancement direct.
* `chmod u+x` : Ajoute le droit d'exécution (`x`) au propriétaire (`u`) du fichier.
* `./` : Désigne le répertoire courant, car Bash ne recherche pas les exécutables dans le dossier actuel par défaut.
* Différence : `bash bonjour.sh` appelle directement l'interpréteur Bash pour lire le fichier (aucun droit `x` n'est nécessaire), tandis que `./bonjour.sh` demande au système d'exécuter le fichier lui-même (nécessite le shebang et le droit d'exécution).

## 03 Variables et saisie
Q3.
* Pas d'espaces autour de `=` : Écrire `bits = "01010101"` fait croire à Bash que `bits` est une commande et `=` son premier argument (`command not found`).
* Apostrophes vs guillemets doubles : Les apostrophes (`'...'`) lors de l'affectation conservent le motif regex tel quel sans que Bash n'interprète les caractères spéciaux (comme `$`). Les guillemets doubles (`"$bits"`) lors de l'utilisation permettent d'évaluer la variable tout en conservant les espaces ou une chaîne vide.

## 04 Décision avec if
Q4.
| Saisie | Résultat attendu | Résultat observé |
| :--- | :--- | :--- |
| `01010101` | Conforme | Conforme |
| `00000000` | Conforme | Conforme |
| `1010101` | Non conforme | Non conforme |
| `101010101` | Non conforme | Non conforme |
| `01020101` | Non conforme | Non conforme |
| *(Entrée vide)* | Non conforme | Non conforme |

Rôle de `^` et `$` : `^` force la correspondance dès le début de la chaîne et `$` jusqu'à la fin de la chaîne, garantissant que toute la saisie respecte le motif et pas seulement une partie.

## 05 MAC et IPv4
Q5.
| Saisie | Résultat attendu | Résultat observé |
| :--- | :--- | :--- |
| `AA:BB:CC:DD:EE:FF` | Acceptée | Conforme |
| `aa:bb:cc:dd:ee:ff` | Acceptée | Conforme |
| `AA:BB:CC:DD:EE:GG` | Rejetée | Non conforme |
| `AA:BB:CC:DD:EE` | Rejetée | Non conforme |

Q6.
| Saisie | Résultat attendu | Résultat observé |
| :--- | :--- | :--- |
| `192.168.20.10` | Acceptée | Conforme |
| `0.0.0.0` | Acceptée | Conforme |
| `255.255.255.255` | Acceptée | Conforme |
| `256.1.2.3` | Rejetée | Non conforme |
| `192.168.001.2` | Rejetée | Non conforme |
| `192x168x1x2` | Rejetée | Non conforme |

Justification du refus de `256` et `001` : Un octet IPv4 est compris entre 0 et 255 ; la regex limite la plage à `25[0-5]` et rejette donc `256`. Les zéros non significatifs en tête sont interdits par le motif (un nombre à 3 chiffres commence par `1` ou `2`, et à 2 chiffres par `1-9`), ce qui rejette `001`.

## 06 Fiche système
Q7.
* `>` puis `>>` : `>` crée ou écrase le fichier rapport dès la première ligne pour repartir d'un fichier vide à chaque exécution et éviter les doublons ; `>>` ajoute les lignes suivantes à la fin sans écraser le début.
* `$(pwd)` : Substitution de commande qui exécute `pwd` et insère le chemin du répertoire courant.

Q8.
Dans un conteneur, le stockage est virtualisé et ne correspond pas à un disque physique classique `/dev/sda`. `df -h .` mesure directement l'espace disponible sur le système de fichiers contenant le dossier courant (`.`), quel que soit le nom du volume sous-jacent.