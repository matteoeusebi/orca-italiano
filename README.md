<p align="center">
  <img src="assets/banner.png" alt="Orca, Pacchetto italiano: menu e impostazioni in italiano. Accanto, le impostazioni Aspetto di Orca con il menu Lingua su Italiano." width="100%">
</p>

<p align="center">
  <a href="orca-plugin.json"><img alt="Allineato a Orca" src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fmatteoeusebi%2Forca-italiano%2Fmain%2Forca-plugin.json&query=%24.version&label=allineato%20a%20Orca&color=3f3f46"></a>
  <a href="LICENSE"><img alt="Licenza MIT" src="https://img.shields.io/badge/licenza-MIT-3f3f46"></a>
  <a href="GLOSSARIO.md"><img alt="Glossario" src="https://img.shields.io/badge/glossario-unico-3f3f46"></a>
</p>

# Italiano per Orca

**L’interfaccia di [Orca](https://github.com/stablyai/orca) in italiano, completa e coerente.** È un plugin di lingua: contiene solo testi, non esegue codice e non chiede autorizzazioni.

> Pacchetto **non ufficiale**, fatto dalla community. Non è affiliato né approvato da Stably, l’azienda che sviluppa Orca.

## Anteprima

<p align="center">
  <img src="assets/screenshot-lingua.png" alt="Le impostazioni di Orca in italiano: pagina Aspetto con il menu Lingua aperto e Italiano selezionato." width="80%">
</p>

## Perché questo pacchetto

- **Copertura completa.** Ogni testo traducibile della versione di Orca a cui è allineato (oltre 18.000 stringhe). Nessuno resta in inglese per dimenticanza.
- **Un solo glossario.** Ogni termine ha una traduzione fissa, scritta in [`GLOSSARIO.md`](GLOSSARIO.md). Lo stesso concetto si chiama allo stesso modo in tutta l’app.
- **Termini git come li usi ogni giorno.** Branch, commit, worktree e pull request restano in inglese, come nella documentazione e nei messaggi di git.
- **Controlli automatici a ogni modifica.** Segnaposto e tag identici all’inglese, stessi a capo, limiti di lunghezza di Orca, apostrofi tipografici, termini del glossario.
- **Riletto contro l’inglese.** I testi ambigui sono stati decisi guardando come li usa il codice di Orca.
- **Aggiornato ogni giorno.** Un controllo quotidiano allinea il pacchetto alla nuova versione di Orca, se ce n’è una.

## Installazione

1. Installa il plugin. Scegli uno dei due modi:
   - **Da terminale:**
     ```sh
     orca plugin install matteoeusebi/orca-italiano
     ```
   - **Da Orca:** apri **Settings → Plugins → Install** e incolla `https://github.com/matteoeusebi/orca-italiano`.
2. Apri **Settings → Appearance → Language** e scegli **Italiano**.

L’interfaccia passa subito all’italiano. Per tornare all’inglese, scegli **English** nello stesso menu.

## Aggiornamento

```sh
orca plugin update matteoeusebi.italiano
```

Il numero di versione del pacchetto è quello di Orca a cui la traduzione è allineata (per esempio `1.4.290`). Con un Orca più nuovo il pacchetto funziona lo stesso: i testi aggiunti dopo restano in inglese fino al prossimo allineamento, di solito entro un giorno.

## Cosa resta in inglese, e perché

- **Termini tecnici di uso comune:** branch, commit, push, merge, worktree, pull request, issue, plugin, prompt. Tradurli renderebbe più difficile seguire documentazione e messaggi di git.
- **Nomi di prodotti e comandi:** Orca, Claude, Codex, GitHub, `git push`, `orca.yaml`.
- **Testi protetti da Orca:** conferme distruttive, finestre di sicurezza e pagina dei plugin restano in inglese con qualsiasi lingua. È una scelta di Orca, non una lacuna del pacchetto.

## Le scelte principali

L’elenco completo, con le regole di stile, è in [`GLOSSARIO.md`](GLOSSARIO.md).

| Inglese | Italiano |
| --- | --- |
| workspace | area di lavoro |
| pane / panel | riquadro / pannello |
| tab | scheda |
| sidebar | barra laterale |
| agent | agente |
| pair, pairing | associare, associazione |
| Settings | Impostazioni |
| branch, commit, worktree, pull request | invariati |

Il tono è informale e diretto: si dà del **tu** e i pulsanti sono all’imperativo («Apri», «Salva», «Riprova»).

## Hai trovato una traduzione sbagliata?

[Apri una segnalazione](https://github.com/matteoeusebi/orca-italiano/issues/new?template=traduzione.yml). Il modulo chiede:

1. il testo che vedi;
2. dove lo vedi (schermata, menu o finestra);
3. come lo scriveresti.

Uno screenshot aiuta molto. Non serve conoscere git.

## Contribuire

Ogni aiuto è benvenuto: una segnalazione, una correzione di una parola o una proposta per il glossario. Come fare, passo passo, è in [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Licenza

[MIT](LICENSE). I testi derivano dal catalogo inglese di Orca, anch’esso con licenza MIT. Orca è un marchio di Stably.

---

## English

Unofficial, community-made Italian UI language pack for [Orca](https://github.com/stablyai/orca). Data only, nothing runs. It covers every translatable string of the Orca version it is aligned to, with one enforced glossary and automated checks (placeholders, tags, line breaks, Orca’s length limits). Not affiliated with or endorsed by Stably. MIT licensed; the strings derive from Orca’s MIT-licensed English catalog.

Install: `orca plugin install matteoeusebi/orca-italiano`, then **Settings → Appearance → Language → Italiano**. Report a wrong translation with the [issue form](https://github.com/matteoeusebi/orca-italiano/issues/new?template=traduzione.yml).
