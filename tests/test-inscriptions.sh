#!/usr/bin/env bash
set -eu

tester() {
    local cas=$1 verdict_attendu=$2 code_attendu=$3
    local rapport code=0

    rapport=$(bash scripts/verifier-sauvegardes.sh \
        config/services-production.txt journaux/nuit.tsv production \
        "journaux/restaurations-$cas.tsv") || code=$?

    if [[ $code -ne $code_attendu ]] ||
       ! grep -Fxq "$verdict_attendu : 3/3 sauvegardes OK (production)" <<< "$rapport"; then
        printf 'Échec pour %s : attendu %s avec le code %s, obtenu code %s\n' \
            "$cas" "$verdict_attendu" "$code_attendu" "$code"
        printf '%s\n' "$rapport"
        return 1
    fi

    printf 'OK : %s donne %s avec le code %s\n' "$cas" "$verdict_attendu" "$code"
}

tester ok GO 0
tester absentes STOP 1
tester echec STOP 1
tester ticket STOP 1
tester temoin GO 0
