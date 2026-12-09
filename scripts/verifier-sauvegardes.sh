#!/usr/bin/env bash
set -u

if [[ $# -lt 3 || $# -gt 4 ]]; then
    echo "Usage : bash $0 INVENTAIRE JOURNAL ENVIRONNEMENT [RESTAURATIONS]" >&2
    exit 2
fi

inventaire=$1
journal=$2
environnement=$3
fichiers=("$inventaire" "$journal")

if [[ $# -eq 4 ]]; then
    fichiers+=("$4")
fi

for fichier in "${fichiers[@]}"; do
    if [[ ! -f "$fichier" || ! -r "$fichier" ]]; then
        echo "Fichier illisible : $fichier" >&2
        exit 2
    fi
done

awk -F '\t' -v environnement="$environnement" '
    FILENAME == ARGV[1] {
        if ($0 != "" && !($0 in attendu)) {
            attendu[$0] = 1
            ordre[++nombre] = $0
        }
        next
    }

    FILENAME == ARGV[2] {
        if ($2 == environnement && ($3 in attendu)) {
            if (!($3 in heure) || $1 >= heure[$3]) {
                heure[$3] = $1
                statut[$3] = $4
                identifiant[$3] = $5
            }
        }
        next
    }

    $2 == environnement && $3 == "inscriptions" {
        if ($4 != "" && $4 == identifiant["inscriptions"] && $1 >= heure_essai) {
            heure_essai = $1
            resultat_essai = $5
        }
    }

    END {
        if (nombre == 0) {
            print "Inventaire vide." > "/dev/stderr"
            exit 2
        }

        for (i = 1; i <= nombre; i++) {
            service = ordre[i]
            if (service in statut) {
                printf "%s : %s (%s)\n", service, statut[service], heure[service]
                if (statut[service] == "OK") {
                    succes++
                }
            } else {
                printf "%s : ABSENT\n", service
            }
        }

        livraison_ok = (succes == nombre)
        if ("inscriptions" in attendu) {
            id = identifiant["inscriptions"]
            if (resultat_essai == "") {
                printf "Restauration inscriptions : preuve absente (%s)\n", id
            } else {
                printf "Restauration inscriptions : %s (%s)\n", resultat_essai, id
            }
            if (resultat_essai != "OK") {
                livraison_ok = 0
            }
        }

        printf "%s : %d/%d sauvegardes OK (%s)\n",
            livraison_ok ? "GO" : "STOP", succes, nombre, environnement
        exit (livraison_ok ? 0 : 1)
    }
' "${fichiers[@]}"
