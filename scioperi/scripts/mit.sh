#!/bin/bash

# Configurazione rigorosa dello script
set -x  # Debug: mostra i comandi eseguiti
set -e  # Interrompe lo script se un comando fallisce
set -u  # Interrompe se viene usata una variabile non definita
set -o pipefail  # Considera fallita una pipeline se uno dei comandi fallisce

# Ottieni il percorso assoluto della cartella dello script
folder="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Crea le cartelle di lavoro necessarie
mkdir -p "$folder"/tmp
mkdir -p "$folder"/tmp/mit
mkdir -p "$folder"/../data/mit

# Elimina tutti i file (non le directory) nella cartella tmp/mit e nelle sue sottocartelle
find "$folder"/tmp/mit -type f -delete

# Anni da scaricare: precedente (per gli inserimenti tardivi), corrente e
# successivo (per gli scioperi già proclamati)
YEAR="$(date +%Y)"
PREV_YEAR=$((YEAR - 1))
NEXT_YEAR=$((YEAR + 1))

BASE_URL="https://scioperi.mit.gov.it/scioperi"
PER_PAGE=100

# Scarica l'elenco di un anno, pagina per pagina, e ne estrae le righe in JSONL.
# stato=all è necessario: senza, il sito restituisce solo gli scioperi "In Programma"
scarica_mit() {
  local anno="$1"
  local html="$folder/tmp/mit/pagina.html"
  local output="$folder/tmp/mit/mit_data_${anno}.jsonl"
  local pagina=1
  local righe

  : > "$output"
  while true; do
    curl -sS --max-time 60 --connect-timeout 10 --fail --retry 4 --retry-delay 5 --retry-all-errors \
      "${BASE_URL}?dataInizio=${anno}-01-01&dataFine=${anno}-12-31&stato=all&per_page=${PER_PAGE}&page=${pagina}" > "$html"

    # La tabella c'è anche quando non ci sono risultati: se manca, la pagina è cambiata
    if ! grep -q '<table' "$html"; then
      echo "ERRORE: nessuna tabella nella pagina $pagina (anno $anno)"
      exit 1
    fi

    righe=$(grep -c 'data-inizio=' "$html" || true)
    if [ "$righe" -gt 0 ]; then
      scrape -be '//tr[@data-inizio]' < "$html" | \
        xq -c '.html.body.tr | if type == "array" then .[] else . end | {
          stato: ."@data-stato",
          inizio: ."@data-inizio",
          fine: ."@data-fine",
          sindacati: ."@data-sindacato",
          settore: ."@data-settore",
          categoria: ."@data-categoria",
          modalita: ."@data-modalita",
          rilevanza: ."@data-rilevanza",
          note: ."@data-note",
          data_proclamazione: ."@data-proclamazione",
          regione: ."@data-regione",
          provincia: ."@data-provincia",
          data_ricezione: ."@data-ricezione"
        } | map_values(if . == null then error("campo assente nella pagina: il sito è cambiato") else . end | gsub("^\\s+|\\s+$"; "") | if . == "" then null else . end)' >> "$output"
    fi

    if [ "$righe" -lt "$PER_PAGE" ]; then
      break
    fi
    pagina=$((pagina + 1))
  done
}

# Scarica e controlla tutti gli anni, prima di toccare i dati pubblicati
for ANNO in "$PREV_YEAR" "$YEAR" "$NEXT_YEAR"; do
  scarica_mit "$ANNO"

  # Se le righe calano di oltre il 10% rispetto a quelle già pubblicate, qualcosa non va
  nuove=$(wc -l < "$folder"/tmp/mit/mit_data_${ANNO}.jsonl)
  pubblicate=0
  if [ -f "$folder"/../data/mit/mit_data_${ANNO}.jsonl ]; then
    pubblicate=$(wc -l < "$folder"/../data/mit/mit_data_${ANNO}.jsonl)
  fi
  if [ $((nuove * 10)) -lt $((pubblicate * 9)) ]; then
    echo "ERRORE: per il $ANNO scaricate $nuove righe, quelle già pubblicate sono $pubblicate"
    exit 1
  fi
done

# Per ciascun anno: elaborazione e file dedicato
for ANNO in "$PREV_YEAR" "$YEAR" "$NEXT_YEAR"; do
  # Anno senza scioperi (di norma il successivo, a inizio anno): nessun file
  if [ ! -s "$folder"/tmp/mit/mit_data_${ANNO}.jsonl ]; then
    continue
  fi

  # Converte le date dal formato DD/MM/YYYY al formato ISO YYYY-MM-DD e ordina per data
  mlr -I --jsonl --from "$folder"/tmp/mit/mit_data_${ANNO}.jsonl put 'if (!is_null($inizio)) {$inizio_iso = strftime(strptime($inizio, "%d/%m/%Y"), "%Y-%m-%d")}' then put 'if (!is_null($fine)) {$fine_iso = strftime(strptime($fine, "%d/%m/%Y"), "%Y-%m-%d")}' then sort -tr 'inizio_iso' -t sindacati

  # Copia il file elaborato nella cartella dati finale, con nome per anno
  cp "$folder"/tmp/mit/mit_data_${ANNO}.jsonl "$folder"/../data/mit/mit_data_${ANNO}.jsonl

  # Converte il file JSONL in formato CSV per compatibilità
  mlr --ijsonl --ocsv unsparsify "$folder"/../data/mit/mit_data_${ANNO}.jsonl > "$folder"/../data/mit/mit_data_${ANNO}.csv
done

# File aggregato dei tre anni, ordinato per data di inizio
# (cat e sort in pipeline: in un'unica catena mlr interpretaba l'ultimo campo come nome file)
mlr --jsonl cat "$folder"/tmp/mit/mit_data_${PREV_YEAR}.jsonl "$folder"/tmp/mit/mit_data_${YEAR}.jsonl "$folder"/tmp/mit/mit_data_${NEXT_YEAR}.jsonl | \
  mlr --jsonl sort -tr inizio_iso -t sindacati > "$folder"/../data/mit/mit_data.jsonl
mlr --ijsonl --ocsv unsparsify "$folder"/../data/mit/mit_data.jsonl > "$folder"/../data/mit/mit_data.csv
