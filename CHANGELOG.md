# Changelog

## 0.6.2 - 2026-12-31

- Nuovo nome Operazioni compra-vendita e icona con casa e chiave nella scheda Home Assistant e nell’interfaccia.
- La scheda Home Assistant usa lo stato stabile e mantiene lo slug esistente per gli aggiornamenti.

## 0.6.1 - 2026-12-31

- Condizioni e costi bancari accessori collegati alle offerte di mutuo, con riferimenti ai documenti e dettagli su soglie ed esenzioni.
- Confronto delle offerte su un orizzonte comune per costi una tantum, periodici e a consumo. Le voci incomplete sono segnalate e i costi accessori restano separati da TAEG, rate e polizze.

- Offerte assicurative collegate ai preventivi di mutuo, con copertura, premio, periodicità, richiesta della banca, inclusione nel TAEG e documento di riferimento.
- Polizze visibili accanto alla proposta di mutuo nel confronto e gestibili dalla scheda Offerte assicurative. I premi sono mostrati separatamente dai costi stimati del mutuo.

## 0.4.0 - 2026-12-23

- Più allegati per documento, selezione multipla e storico delle versioni per singolo allegato.
- Possibilità di separare una vecchia versione come allegato e di eliminare un allegato intero, con verifica dei collegamenti e nuova verifica manuale del documento.
- Migrazione automatica degli storici precedenti senza modificare gli ID delle versioni o il formato dei backup. Questa release comprende anche le correzioni elencate nella 0.3.3.

## 0.3.3 - 2026-12-23

- Corrette le modifiche a transazioni già chiuse e impedita l’aggiunta o riapertura di voci da fare nelle attività completate.
- Reso più efficiente il controllo dei cicli tra dipendenze e corretto il titolo dei report che comprendono più operazioni.
- Il pulsante Riprova rivalida la sessione dopo un errore iniziale. Le richieste con origine non valida ricevono una risposta 403.
- Aggiornate le dipendenze di archiviazione, del server statico e della build. Il formato dei backup e lo schema dei dati restano compatibili.

## 0.3.2 - 2026-10-28

- Icona dell’add-on Home Assistant con lo stesso simbolo e colore del marchio dell’app, in formato PNG 128 × 128.

## 0.3.1 - 2026-10-28

- Apertura Home Assistant Ingress su `index.html`, evitando il percorso `//` che il server statico rifiuta con 403 Forbidden.
- Nome del pacchetto nel lockfile allineato a home manager.

## 0.3.0 - 2026-10-28

- Nome visibile dell’app, add-on, report ed esportazioni aggiornato a home manager.
- Nuove installazioni con operazione vuota e impostazioni neutre; dati già salvati e backup precedenti compatibili.
- Dati dimostrativi sintetici separati dai dati iniziali di produzione; riferimenti personali rimossi da sorgenti e documentazione.
- Controllo automatico dei file destinati alla pubblicazione e protezioni Git/Docker per dati privati, archivi e credenziali.
- Smoke test Docker con volume temporaneo dedicato, per evitare errori di permessi durante la pulizia sui runner Linux.

## 0.2.1 - 2026-10-28

- Font Noto Sans per testi, titoli, date e importi dell’interfaccia, incluso localmente nell’app per funzionare senza servizi esterni.

## 0.2.0 - 2026-10-28

- Ripristino dei backup completi da Impostazioni, anche tramite Home Assistant Ingress: upload, verifica, riepilogo e conferma esplicita.
- Attivazione del dataset verificato senza riavvio e conservazione dei dati precedenti, scaricabili e reimportabili dall’interfaccia.
- Preservazione delle opzioni dell’add-on e delle sessioni; protezione dalle scritture di finestre obsolete e dagli upload documentali in corso.
- Compatibilità con i backup 0.1.0, limiti di upload e decompressione e rifiuto dei backup non integri o incompatibili.
- Il dataset attivo e le copie precedenti sono indicizzati in `active-dataset.json`: per un downgrade a 0.1.0 usare un backup separato, senza riutilizzare direttamente il volume dopo un ripristino.

## 0.1.0 - 2026-10-28

- Prima versione del gestionale con importazione iniziale configurabile.
- React, Mantine 9, Fastify, SQLite con migrazioni, audit e controlli delle revisioni.
- Archivio documentale privato, versioni, hash, anteprime e verifica manuale.
- Attività, obblighi, calendario, mutui, scenari, movimenti e checklist del rogito.
- Report PDF, CSV e JSON; archivio ZIP, backup coerente e ripristino verificato.
- Packaging per Home Assistant OS con Ingress e alternativa Docker Compose.
