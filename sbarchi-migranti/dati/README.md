# Introduzione

Questo è un insieme di dati pubblicati nel contesto del progetto "[**Liberiamoli tutti**](https://datibenecomune.substack.com/about)", e in particolare nel "[numero zero](https://datibenecomune.substack.com/p/il-numero-zero)".

## Dati

Sono in formato `CSV`, con separatore `,` e con codifica `UTF-8`. Sono aggiornati in automatico due volte a settimana, il lunedì e il giovedì. Lo schema dei file è descritto nel [datapackage](italian-immigration-datapackage.json), in formato [Frictionless Data](https://specs.frictionlessdata.io/data-package/).

<!-- ultimo-report -->
Ultimo report incluso: **04/12/2026** (187 report dal 30/09/2019).
<!-- /ultimo-report -->

La fonte è il "[Cruscotto statistico giornaliero](https://libertaciviliimmigrazione.dlci.interno.gov.it/documentazione/dati-e-statistiche/cruscotto-statistico-giornaliero)" del Ministero dell'Interno.<br>
Copia dei PDF del cruscotto è disponibile in [questa cartella](https://github.com/ondata/liberiamoli-tutti/tree/main/sbarchi-migranti/rawdata/pdf), con un [manifest](../rawdata/pdf/manifest.csv) che per ogni file riporta URL, impronta `sha256` e se è ancora pubblicato sul sito.

Anomalie della fonte, correzioni e scelte fatte nell'estrazione sono descritte in [`note-sui-dati.md`](note-sui-dati.md).

👉 **Nota Bene**: questi sono rilasciati con **licenza** [**CC-BY 4.0**](https://creativecommons.org/licenses/by/4.0/deed.it): li **puoi usare liberamente**, anche per scopi commerciali, ma devi **citare la fonte**, scrivendo semplicemente "Fonte: [Liberiamoli tutti!](https://datibenecomune.substack.com/)" e inserendo il link ipertestuale a `https://datibenecomune.substack.com/`.

### Accoglienza

Si tratta dei numeri dell'**accoglienza**, per **regione** di accoglienza e per tipologia.

La tabella è nei report del 15 e di fine mese; nei report fuori dalla cadenza quindicinale, come quelli del 28 e del 30 ottobre 2026, non c'è.

Il file è [`accoglienza.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/accoglienza.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Regione | string | La regione di accoglienza, così come riportata nei report |
| Data_Report | date | La data del report PDF, da cui sono estratti i dati |
| Immigrati presenti negli hot spot | integer | Il numero di persone migranti presenti negli hotspot nella regione |
| Immigrati presenti nei centri di accoglienza | integer | Il numero di persone migranti presenti nei centri di accoglienza nella regione |
| Immigrati presenti nei centri SIPROIMI | integer | Il numero di persone migranti presenti nei centri SIPROIMI (Sistema di Protezione per Richiedenti Asilo e Rifugiati) nella regione |
| Immigrati presenti nei centri SAI | integer | Il numero di persone migranti presenti nei centri SAI (Sistema di Accoglienza e Integrazione) nella regione |
| CodiceRegione | string | Il codice identificativo Istat della regione. È un'informazione non presente nel report, che abbiamo aggiunto per rendere i dati più "usabili" |
| DenominazioneRegione | string | La denominazione ufficiale della Regione. È un'informazione non presente nel report, che abbiamo aggiunto per rendere i dati più "usabili" |

Alcune note sulle tipologie di accoglienza:

- **Hotspot**
  - Sono i cosiddetti "centri di crisi", ossia centri governativi situati presso le aree di sbarco con lo scopo di fornire una primissima assistenza sanitaria, di effettuare e procedure di pre-identificazione e fotosegnalamento e per la somministrazione delle informazioni sulle procedure dell'asilo
- **Centri di accoglienza**, si dividono in:
  - CENTRI GOVERNATIVI: centri dedicati ai richiedenti asilo, con funzioni di assistenza sanitaria, sociale e mediazione linguistica/culturale. Questi centri sono atti ad avviare la procedura di verifica della domanda di protezione internazionale;
  - CENTRI DI ACCOGLIENZA STRAORDINARIA (CAS): centri attivati dalle prefetture in caso di esaurimento dei posti nei centri governativi i cui servizi di prima accoglienza ricalcano questi ultimi.
- **SAI (Sistema di Accoglienza e Integrazione)**
  - Sistema dedicato quasi esclusivamente ai titolari di protezione e ad alcune categoria di migranti (minori stranieri non accompagnati, vulnerabili, richiedenti ucraini e afghani, ecc.). Il sistema è gestito dal Servizio Centrale dell'ANCI e i progetti sono assegnati agli enti locali, con funzioni di orientamento lavorativo e integrazione.
- **SIPROIMI (Sistema di Protezione per Richiedenti Asilo e Rifugiati)**
  - Era costituito dalla rete degli enti locali per la realizzazione di progetti di accoglienza integrata. Il sistema, ad oggi sostituito dal SAI, escludeva la possibilità di accogliere anche i richiedenti asilo, essendo dedicato solo a coloro che beneficiavano già di protezione o a categorie particolari (come i minori non accompagnati anche se richiedenti asilo).

### Nazionalità

Si tratta delle **nazionalità** dichiarate al momento dello sbarco per l'anno del report, alla data del report.

Il file è [`nazionalita.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/nazionalita.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data_Report | date | La data del report PDF, da cui sono estratti i dati |
| Nazione | string | Nazionalità dichiarate al momento dello sbarco, per l'anno della data del report, espressa come nome della nazione, così come riportate nel report |
| ISO_3166-1 | string | Il codice [`ISO 3166-1 alpha-2`](https://it.wikipedia.org/wiki/ISO_3166-1_alpha-2) della nazione. È un'informazione non presente nel report, che abbiamo aggiunto per rendere i dati più "usabili" |
| Valore | integer | Il numero di persone migranti provenienti dalla nazione |


### Sbarchi giornalieri

Si tratta dei numeri degli **sbarchi giornalieri** per anno, mese e giorno.

Ogni report riporta i giorni del suo mese fino alla data del report. Il dato si ferma al report del 31 maggio 2026: dal 15 giugno 2026 il PDF riporta solo i totali mensili.

Il file è [`sbarchi-per-giorno.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/sbarchi-per-giorno.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data | date | La data dello sbarco |
| Valore | integer | Il numero di persone migranti sbarcate quel giorno |
| Note | string | Eventuali note presente nel report |
| Fonte | string | Fonte dei dati, così come da report |
| Data_Report | string | La data del report PDF, da cui sono estratti i dati |

### Sbarchi mensili

Si tratta dei numeri degli **sbarchi per mese**, così come riportati in ogni report: dal 2017 nel formato del PDF in uso fino al 31 maggio 2026, degli ultimi tre anni nel formato successivo. Ogni report riporta i mesi fino a quello del report; i valori dello stesso mese possono cambiare da un report all'altro, per i consolidamenti.

Il file è [`sbarchi-mensili.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/sbarchi-mensili.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data_Report | date | La data del report PDF, da cui sono estratti i dati |
| Anno | integer | L'anno |
| Mese | integer | Il mese, da 1 a 12 |
| Valore | integer | Il numero di persone migranti sbarcate nel mese |
| Mese_in_corso | string | `si` se è il mese del report, quindi un dato parziale; altrimenti `no` |

### Minori stranieri non accompagnati

Si tratta dei **minori stranieri non accompagnati** sbarcati, dal 1° gennaio fino a una data, per anno. Nel formato del PDF in uso fino al 31 maggio 2026 ogni report riporta i due anni precedenti interi e l'anno in corso; nel formato successivo l'anno in corso confrontato con lo stesso periodo dei due anni precedenti e la serie annuale dal 2014.

Il file è [`minori-non-accompagnati.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/minori-non-accompagnati.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data_Report | date | La data del report PDF, da cui sono estratti i dati |
| Anno | integer | L'anno |
| Fino_Al | date | Il dato va dal 1° gennaio di `Anno` a questa data, inclusa. `Anno-12-31` è l'anno intero |
| Valore | integer | Il numero di minori stranieri non accompagnati sbarcati |

### Rimpatri

Si tratta dei **rimpatri forzati** e dei **rimpatri volontari assistiti**, dal 1° gennaio fino a una data, per anno. Sono nel PDF dal report del 15 giugno 2026: l'anno in corso confrontato con lo stesso periodo dei due anni precedenti, e la serie annuale dal 2014.

`forzati` riprende la voce «Rimpatri forzati» del Cruscotto del Ministero, così come è scritta. Quella voce non comprende solo gli allontanamenti eseguiti materialmente dall'amministrazione: in diversi anni include anche le ottemperanze autonome, cioè le partenze fatte da sé in adempimento di un ordine di allontanamento, senza accompagnamento. Nel 2025, per esempio, i 6.097 rimpatri forzati del Cruscotto sono 4.784 rimpatri eseguiti dall'amministrazione e 1.313 ottemperanze autonome; i 675 rimpatri volontari assistiti sono a parte. La scomposizione è nella [tabella 4 del report «Espulsioni 2026»](https://trattenuti.actionaid.it/wp-content/uploads/2026/10/Espulsioni-2026.pdf#page=41) di ActionAid Italia e Università di Bari (progetto Trattenuti), che nella pagina precedente (p. 40 del PDF) descrive anche le definizioni usate.

Il file è [`rimpatri.csv`](https://raw.githubusercontent.com/ondata/liberiamoli-tutti/main/sbarchi-migranti/dati/rimpatri.csv), ed è composto dalle colonne descritte a seguire.

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data_Report | date | La data del report PDF, da cui sono estratti i dati |
| Tipo | string | `forzati` oppure `volontari assistiti` |
| Anno | integer | L'anno |
| Fino_Al | date | Il dato va dal 1° gennaio di `Anno` a questa data, inclusa. `Anno-12-31` è l'anno intero |
| Valore | integer | Il numero di persone rimpatriate |

### Anagrafica report

Abbiamo inserito anche il file [`anagrafica-report.csv`](anagrafica-report.csv), che contiene i dati di anagrafica dei report PDF: per ogni data di report, l'URL del report PDF. Gli URL puntano al vecchio sito del Ministero, che non è più raggiungibile: gli URL attuali sono nel [manifest](../rawdata/pdf/manifest.csv).

| Nome colonna | Tipologia colonna | Descrizione colonna |
| ---- | ---- | ----------- |
| Data_Report | string | La data del report PDF, da cui sono estratti i dati |
| URL | string | L'URL del report di quella data |

## Altre fonti

Una parte di questi dati è pubblicata anche da altre fonti, a volte con più dettaglio. Verifica fatta il 5 novembre 2026.

| Fonte | Cosa pubblica | Rispetto a questi dati |
| ---- | ---- | ---- |
| [UNHCR, pagina Italia](https://data.unhcr.org/en/situations/europe-sea-arrivals/location/24521) | Sbarchi per nazionalità dall'inizio dell'anno, in CSV e JSON, con circa 29 paesi. Report settimanali e mensili in PDF con paese di imbarco, regione di sbarco e minori non accompagnati per nazionalità | Usa i dati del Ministero dell'Interno, con più dettaglio. Il CSV copre solo l'anno in corso, lo storico è nei PDF |
| [Frontex](https://www.frontex.europa.eu/what-we-do/monitoring-and-risk-analysis/migratory-map/) | Attraversamenti irregolari delle frontiere per mese, rotta e nazionalità, in xlsx, aggiornati ogni mese | La rotta del Mediterraneo centrale non coincide con l'Italia. Conta gli attraversamenti, non le persone |
| [Ministero del Lavoro, minori stranieri non accompagnati](https://www.lavoro.gov.it/temi-e-priorita/immigrazione/focus-on/minori-stranieri/pagine/dati-minori-stranieri-non-accompagnati) | Minori non accompagnati presenti in Italia per nazionalità, età, genere e regione. Dashboard mensile da giugno 2023, prima report in PDF | Conta i minori presenti, non quelli sbarcati. Ha l'età e la nazionalità, che il cruscotto non riporta |
| [SAI, posti per sito](https://www.retesai.it/wp-content/uploads/2026/10/Posti-SAI-per-sito-30.09.2026.pdf) | Posti del Sistema di accoglienza e integrazione per regione e tipo di progetto, in PDF | Le presenze SAI per regione coincidono con quelle del cruscotto |
| [ActionAid e Openpolis, Centri d'Italia](https://www.actionaid.it/press-area/frontiera-ovunque-centri-italia-2026/) | Dati sui centri di accoglienza ottenuti con accesso civico | Annuali, non quindicinali |

Non abbiamo trovato altrove, in formato leggibile da un programma:

- le presenze in accoglienza per regione e tipo di struttura, ogni quindici giorni, dal 30/09/2019;
- i rimpatri forzati e volontari per anno, dal 2014. Non abbiamo verificato cosa pubblica Eurostat sui rimpatri;
- una serie continua dal 2019, con un formato unico e le anomalie della fonte corrette e documentate;
- l'archivio dei PDF del cruscotto, compresi quelli non più pubblicati sul sito del Ministero (vedi il [manifest](../rawdata/pdf/manifest.csv), colonna `sul_sito`).

## Note

### Tipologia dati

La colonna `Tipologia colonna` indica il tipo di dato presente nella colonna. I tipi sono:

- `date`: Questo tipo di campo è utilizzato per contenere date e/o orari. Nel contesto di questo dati si tratte di date in formato anno-mese-giorno (YYYY-MM-DD), come ad esempio `2020-01-18`;
- `integer`: Un campo di tipo integer contiene numeri interi, senza decimali;
- `string`: Questo tipo di campo è utilizzato per testo o combinazioni di caratteri. Può contenere lettere, numeri e simboli.
