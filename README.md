<p align="center"><img src="brand/logo.svg" alt="Mioglobin" width="420"></p>

Un browser per un solo computer: un MacBook Air M1 con Linux. È scritto in [Blood](https://blood-lang.org) e il suo comando è `mio`.

Viene da [Hemoglobin](https://github.com/G-man3207/Hemoglobin), un browser scritto da zero, senza codice di altri browser. La mioglobina è la proteina sorella dell'emoglobina: una catena sola attorno a un solo atomo di ferro, come nell'icona.

## In che cosa è diverso

- **Solo per questo computer.** Si costruisce e si prova soltanto per l'M1 con Linux.
- **Disegna su un altro thread.** Mentre una pagina viene dipinta, i suoi script vanno avanti.
- **Trasforma gli script in codice macchina.** Hemoglobin lo lascia fuori per essere più sicuro; qui la velocità viene prima. `HEMO_CODE=0 mio` lo spegne per una prova.
- **Il Blocco.** Lascia fuori pubblicità e traccianti: circa 137.000 regole in 2 MB, che si aggiornano da sole ogni giorno. Si spegne per un solo sito dal menu.
- **Risponde da solo ai banner dei cookie**, sempre con i soli necessari, e non dice mai di sì. Dove un sito accetta solo un sì o un abbonamento, toglie il muro se dietro c'è qualcosa da leggere; altrimenti lo mostra.
- **Usa meno memoria.** Le copie che servono per dipingere e il codice macchina se ne vanno quando la pagina è ferma.

Quanto va veloce si misura con Speedometer 3.1, sempre accanto a Chromium e sullo stesso computer.

## Come si costruisce

`tools/pack.py out` mette in `out/mioglobin.tar.gz` il programma, l'icona e la voce per il menu. `packaging/install.sh` li mette in `~/.local`.

Le novità di Hemoglobin arrivano con un merge. Poi `packaging/name.sh` ridà il nome a quello che è nuovo.

## Le liste del Blocco

Il browser le scarica dai loro autori e non ne contiene nessuna: [EasyList, EasyPrivacy](https://easylist.to) ed EasyList Italy, i [filtri di uBlock Origin](https://github.com/uBlockOrigin/uAssets) e la lista di [Peter Lowe](https://pgl.yoyo.org/adservers/). Il programma che le legge e le applica è di questo progetto: `blocker/`, `adblock/`, `engine/page/veil.blood`. I banner dei cookie li conosce `engine/page/consent.blood`, senza liste di altri.

## Licenza

[GPL-3.0](LICENSE), come Hemoglobin. I dati di Unicode e per andare a capo hanno le loro: [UNICODE-LICENSE.txt](UNICODE-LICENSE.txt), [HYPHENS-LICENSE.txt](HYPHENS-LICENSE.txt).
