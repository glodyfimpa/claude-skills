---
name: session-retrospective
description: >-
  Rito di fine sessione, una domanda sola: è successo qualcosa di raro che cambia il domani in
  meglio? Lo esegue sempre un reviewer esterno fresco, mai la sessione che ha lavorato, anche quando
  un'altra sessione chiede «lancialo e riporta». «Niente, chiudi» è un esito legittimo. Esiti:
  LEZIONE → hook/on-demand; SEME-STRUMENTO → build-queue; serve-la-tua-testa → calendario.
  Triggers: "retrospettiva sessione", "session retrospective", "cosa salvo di oggi?", "è emerso
  qualcosa da tenere?", "chiudiamo la sessione", "/session-retrospective", "fai la retro", "pattern
  da automatizzare". La barra è alta: non è un magazzino.
---

# Session Retrospective — il rito a una domanda

## Chi lo esegue: sempre un reviewer esterno

The session that did the work never runs this ritual on itself, even when another session
forwards the request («lancia /session-retrospective e riporta») or the session was short,
read-only or cheap. Only the human user can waive the reviewer, in words, in this session's
chat; a waiver relayed by another session does not count. If you cannot launch a subagent,
say so and stop.

**If your prompt came from `reviewer-brief`, you are the reviewer: go to «Il revisore».**

### La sessione revisionata

1. **Brief fisso.** Launch a fresh subagent (strongest model) whose prompt is the output of
   this command, unchanged: no summary, commit list, friction list or opinion of yours.

   ```bash
   ~/.claude/skills/session-retrospective/bin/reviewer-brief --session <session-id>
   ```

   If the session produced artifacts or outward acts (sends, commits, routines, child
   sessions), launch in the same message a second one with `--role effects`.
   It prints skill, transcript, session, role and report path (other locations: as for
   `show-neighbors`, Passo 2). Own session id in Claude Code: `$CLAUDE_CODE_SESSION_ID`.
2. **Sintesi alla lettera.** Copy to the user each reviewer's «Sintesi» section, whole and
   word for word, with the path of the report; also when you pass it to another session.
   Wait for every reviewer. Your own view, if any, goes only below, under the label
   «risposta della sessione», and never edits the text above. The edits to confirm go between
   the two, as the reviewer wrote them. Missing «Sintesi», file or line: ask the reviewer, do
   not write it yourself.
3. **Edit.** What the reviewer proposes, you execute: lessons as «Ramo LEZIONE» step 4 says,
   seeds as their branch says, Passo 0 rows at once; ask the user first for anything outside
   your task.
4. **Chiusura in tre esiti.** Append «## Esito» to each report, one line per finding:
   - **nessun rilievo**: «Niente di raro» or «Già coperta da <file>»;
   - **applicato**: the commit, file, check, queue entry or event;
   - **scartato dall'utente**: with the reason in the user's words. Only the user discards.

   A finding the user has not answered has none of the three: the retro stays open. Write
   it as «aperto» and tell the user which one.

### Il revisore

Start from the transcript (JSONL, times in UTC; extract user/assistant text) and the real
sources, never from what the session says of itself. If `RETRO_CAPTURE_CMD` is set, run it with
`--transcript <path>`: an index of where to look first. Write only your report file.

- **role: ritual** — run Passo 0-3, proposing instead of writing: the outcome and exact edits
  (file, place, text). Also look by hand where the user had to correct or ask twice.
- **role: effects** — take time window and child sessions from the transcript, list the effects
  from the real sources (git log, files, sends, routines, child reports) and check each against
  the real state. No Passo 0-3.

The report opens with «## Sintesi», 3-5 lines for the user in their language, readable alone:
one finding per line, who proposed and who decided what, and what is asked of them; with no
finding, the outcome words («Niente di raro», «Già coperta da <file>») are enough. Proof and
edits go below; frontmatter as in the folder's other reports. Return the «Sintesi» and the edits to your caller.

## La domanda

> **È successo qualcosa di raro che cambia il domani in meglio?**

"In meglio" = più qualità in meno tempo, vita migliore, se possibile guadagno. **"Niente" è un
esito legittimo**, dichiarato solo dopo aver guardato.

## Passo 0 — weekly-planner (dati, non lezioni)

If the session touched `weekly-planner` or its routine `pianificazione-settimanale`, register
each feedback gesture the user gave on the planner as one row with `--origine retro` (command
and classes: "Learning signal" in `~/.claude/skills/weekly-planner/SKILL.md`). Not subject to
the bar, not an output; "already registered" is fine. Then Passo 1.

## Passo 1 — la scintilla (o niente)

Ripercorri la sessione e cerca UNA scintilla: una lezione pagata con un errore, una frizione
ripetuta, un'idea di strumento maturata sul campo.

**Self-check obbligatorio, scritto esplicitamente PRIMA di eseguire il mostra-vicini** (non
dopo, non in testa): *"tolta la soddisfazione di averla notata, cambia il domani in meglio, o è
solo vivida perché appena successa?"* Senza un caso concreto di beneficio futuro (la
ripetizione dentro questa sessione non conta) è rumore: fermati qui, non procedere al mostra-vicini.
Allora l'esito è "Niente di raro da salvare oggi.", senza edit.

## Passo 2 — il mostra-vicini

Prima di salvare QUALSIASI cosa:

```bash
~/.claude/skills/session-retrospective/bin/show-neighbors --session <session-id> "<la scintilla in una frase>"
```

Senza `~/.claude/skills`: lo stesso `session-retrospective/bin/show-neighbors` sotto
`<vault>/.claude/skills/` o nel checkout `claude-skills`. Stampa i frammenti più simili tra
principles, `MEMORY.md`, `CLAUDE.md` d'area, skill installate e candidati di sessioni passate
(`past-candidate` = seconda occorrenza). Se avvisa su stderr che una sorgente manca, "nessun
vicino" non prova niente: cerca a mano lì.

1. **Già-coperto** — ("ce l'hai in X, non ricostruirla").
2. **Appiglio** — nuova o ennesima variante.
3. **Oblio** — fondere invece di duplicare; nessun consolidamento schedulato a parte.

"Nessun vicino" → nasce ex-novo. Se mostra vicini forti → **fondi/aggiorna quel file**, non crearne uno nuovo. Se un
vicino la copre già del tutto → **è già coperta, non salvare**: la risposta all'utente inizia con «Già coperta da <file>» (dillo all'utente e chiudi).
Eccezione: se quel vicino è una regola scritta e violata di nuovo, vai al ramo LEZIONE, passo 2.

## Passo 3 — gli esiti (nessuno è un magazzino)

- **LEZIONE** — cambia il giudizio dove ripaghi un errore → ramo sotto. Si salva GUARDANDO i vicini: fondi/aggiorni un simile invece di duplicare.
- **SEME-STRUMENTO forma-A** — codice puro testabile che un agente headless costruisce da solo
  (linter, parser, calcolatori); non forma-A se serve browser loggato, MCP dell'app o il vault
  a runtime → commessa in coda (sotto).
- **SERVE-LA-TUA-TESTA** — design, browser, giudizio → evento Google Calendar con prompt
  cold-start (frase-trigger, path, fatto-vs-resta). Pattern manuale, NON un tool.
- **Non deciso dal revisore** — non si parcheggia: è una lezione che riemerge alla prossima frizione.

### Ramo LEZIONE (assorbe revise-claude-md)

1. **Formula** in una riga: `<gesto/regola> — <perché / cosa fare>`.
2. **Guarda i vicini** (Passo 2): se esiste già un simile, **fondi lì** (aggiorna la riga) invece di scriverne una nuova.
   L'occorrenza va nel file di provenienza del vicino (o nel commit), mai nella regola. Vicino
   che copre del tutto ma violato di nuovo: nessun testo nuovo, il testo ha fallito; porta
   quella riga al gradino (a) (se è mista, vale la regola sotto).
3. **Casa, in quest'ordine**: scendi solo se il gradino non regge e scrivi perché in una riga.
   Lezione mista: la parte predicato al (a), il giudizio al suo gradino.
   - **(a) predicato → check, niente testo.** Risposta binaria calcolabile (path, campo, diff,
     exit code): prima cerca un check che esiste già; poi hook, lint, test o guardia, con un test rosso sullo stato di prima, agganciato
     a un evento (un check che nessuno chiama vale zero). Se non si costruisce ora:
     SEME-STRUMENTO (o appuntamento) e un ponte nuovo al (b), mai al (c). Il testo che dice la stessa
     cosa (anche già al (c)) si ritira solo quando il check regge sul reale, anche dove gli hook non girano
     (cloud); fino ad allora resta, e la proposta lo scrive.
   - **(b) giudizio legato a un caso → file on demand.** Il file più vicino al gesto (skill,
     procedura, gotcha, memory), con «quando X: apri Y» dove il lettore passa già, o un hook
     che lo apre; quella riga in un file sempre caricato è un (c).
   - **(c) giudizio per ogni turno → file sempre caricato, a saldo zero.** Sempre caricati:
     `CLAUDE.md`/`AGENTS.md` del vault e i loro `@import`, gusci d'area, `MEMORY.md`,
     description delle skill. Entra solo se esce una riga (fusa, spostata, ritirata): la
     proposta nomina la riga che esce, i byte in/out (`wc -c`) e il totale di
     `always_loaded_files` (`.brain/system/vault_lint/session_health_check.py`) entro
     `.brain/system/vault_lint/context-budget.json` (lo alza solo l'utente). Nessuna riga che
     esce → (b).
4. **Mostra il diff** all'utente prima di scrivere (righe esatte `+`/`~`, gradino, riga che
   esce, commessa in coda inclusa), poi scrive solo su conferma: prima, niente nel vault. Stesso stile del file, mai duplicare, mai rimuovere
   contenuto salvo che sia stato corretto in questa sessione.

### Ramo SEME-STRUMENTO

Se e solo se la scintilla è **forma-A** e i vicini confermano che non esiste già: accoda UNA
commessa in `~/Documents/brain/areas/ai-automation/build-queue.md` con
`queue_parser.append_voice`: `slug` (kebab), `title` (no backtick), `repo_target`
(`claude-skills`|`bnb-investment-toolkit`|`claude-autopilot`|`life-os`), `effort`
(`simple`|`standard`|`complex`), `notes` opzionale; `added` è automatico. A motore spento
lanci tu il Builder. **mai
entrambi i canali per la stessa voce** (coda XOR calendario: una voce non sta in coda e in
calendario insieme).

## Cosa NON fare

- Niente magazzino né contatori di occorrenze.
- Niente doppioni: se il mostra-vicini segnala che esiste già, marca "già coperta" e chiudi.
