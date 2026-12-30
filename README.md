<p align="center"><img src="brand/logo.svg" alt="Mioglobin" width="420"></p>

Un browser per un solo computer: un MacBook Air M1 con Linux. È scritto in [Blood](https://blood-lang.org) e il suo comando è `mio`.

Viene da [Hemoglobin](https://github.com/G-man3207/Hemoglobin), un browser scritto da zero, senza codice di altri browser. La mioglobina è la proteina sorella dell'emoglobina: una catena sola attorno a un solo atomo di ferro, come nell'icona.

## In che cosa è diverso

- **Solo per questo computer.** Si costruisce e si prova soltanto per l'M1 con Linux.
- **Disegna su un altro thread.** Mentre una pagina viene dipinta, i suoi script vanno avanti.
- **Trasforma gli script in codice macchina.** Hemoglobin lo lascia fuori per essere più sicuro; qui la velocità viene prima. `HEMO_CODE=0 mio` lo spegne per una prova.

Quanto va veloce si misura con Speedometer 3.1, sempre accanto a Chromium e sullo stesso computer.

## Come si costruisce

`tools/pack.py out` mette in `out/mioglobin.tar.gz` il programma, l'icona e la voce per il menu. `packaging/install.sh` li mette in `~/.local`.

Le novità di Hemoglobin arrivano con un merge. Poi `packaging/name.sh` ridà il nome a quello che è nuovo.

## Licenza

[GPL-3.0](LICENSE), come Hemoglobin. I dati di Unicode e per andare a capo hanno le loro: [UNICODE-LICENSE.txt](UNICODE-LICENSE.txt), [HYPHENS-LICENSE.txt](HYPHENS-LICENSE.txt).
