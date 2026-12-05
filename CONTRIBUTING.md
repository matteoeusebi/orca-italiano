# Contribuire

Grazie per voler migliorare l’italiano di Orca. Qui trovi come segnalare un errore, come correggerlo tu e come allineare il pacchetto a una nuova versione di Orca.

## Prima di tutto: il glossario

Leggi [`GLOSSARIO.md`](GLOSSARIO.md). È vincolante: ogni stringa segue le stesse scelte di termini e di tono. Se pensi che una scelta del glossario sia sbagliata, apri una issue e proponi l’alternativa: si cambia il glossario, poi tutte le stringhe insieme, mai una sola.

## Segnalare una traduzione sbagliata

Usa il modulo [Traduzione da correggere](https://github.com/matteoeusebi/orca-italiano/issues/new?template=traduzione.yml). Bastano il testo che vedi, dove lo vedi e come lo scriveresti. Non serve conoscere git.

## Correggere una stringa

Le traduzioni stanno tutte in [`locales/it.json`](locales/it.json). Le chiavi sono le stesse del catalogo inglese di Orca.

1. Cerca nel file il testo sbagliato.
2. Correggi solo il valore, non la chiave.
3. Lascia identici all’inglese:
   - i segnaposto `{{nome}}` e `$t(...)`;
   - i tag `<0>…</0>`, `<bold>…</bold>`;
   - il numero di a capo (`\n`), gli spazi iniziali e finali, la punteggiatura finale.
4. Usa l’apostrofo tipografico: `l’host`, non `l'host`.
5. Apri una pull request. Nella descrizione scrivi dove compare il testo e perché la nuova versione è migliore.

Piccole correzioni si possono fare anche dal sito di GitHub: apri `locales/it.json`, premi la matita, modifica e proponi la modifica.

## Controlli in locale

Serve solo Python 3.9 o successivo, senza dipendenze.

```sh
python3 tools/packtool.py check <versione> --warnings   # locales/it.json contro l'inglese di quella versione di Orca
python3 -m unittest discover -s tests                   # test degli strumenti
orca plugin validate .                                  # controllo di Orca
```

`<versione>` è quella in `orca-plugin.json`, campo `version`. Una pull request è pronta quando `check` dà `0 errors` e copertura 100%.

Le eccezioni ai controlli, una per chiave e con il motivo evidente dal testo, stanno in `tools/exceptions.json`. Non aggiungerne per far passare un controllo: correggi la traduzione.

## Allineare a una nuova versione di Orca

Di solito lo fa ogni giorno un agente automatico, seguendo [`tools/UPDATE_PROMPT.md`](tools/UPDATE_PROMPT.md). A mano:

```sh
python3 tools/packtool.py status                             # versione del pacchetto e ultima di Orca
python3 tools/packtool.py pending <nuova> --old <attuale>    # scrive in .work/in/ solo i testi nuovi o cambiati
# traduci ogni .work/in/NNN.json in .work/out/NNN.json ({"id": "traduzione"}), seguendo GLOSSARIO.md
python3 tools/packtool.py chunk 0                            # controlla un blocco tradotto
python3 tools/packtool.py merge <nuova>                      # unisce e toglie i testi che Orca non usa più
python3 tools/packtool.py check <nuova> --warnings
python3 tools/packtool.py bump <nuova>                       # aggiorna versione e descrizione in orca-plugin.json
```

Poi commit `feat: align to Orca <nuova>` e tag `v<nuova>`.

## Icona e copertina

I sorgenti sono in `assets/src/` (SVG). Per rigenerare i PNG servono Google Chrome, ImageMagick (`magick`) e il font [Geist](https://vercel.com/font):

```sh
sh assets/src/render.sh
```

| File | Uso |
| --- | --- |
| `assets/icon.png` (256×256) | icona del plugin in Orca |
| `assets/icon-512.png`, `assets/icon-light-512.png` | icona grande, versione scura e chiara |
| `assets/cover.png` (1600×1000) | copertina della pagina del plugin in Orca |
| `assets/banner.png` (1280×640) | testata del README e anteprima social di GitHub |
| `assets/screenshot-lingua.png` | screenshot reale del menu Lingua, usato nel README, nella copertina e nel banner |

Per cambiare lo screenshot: sostituisci `assets/screenshot-lingua.png` con uno nuovo da 1600×1000 e lancia `sh assets/src/render.sh`. Se la parte da mostrare è in un altro punto, correggi il `viewBox` di `<svg id="screenshot">` in `assets/src/cover.svg` e `assets/src/banner.svg` (x, y, larghezza, altezza in pixel dello screenshot).

## Messaggi di commit

Formato `<tipo>: <descrizione>`, con tipo tra `feat`, `fix`, `docs`, `chore`, `test`. Esempio: `fix: «Discard» tradotto come «Scarta» nel pannello modifiche`.
