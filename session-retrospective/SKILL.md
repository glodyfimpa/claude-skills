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

## Who runs the ritual: an external reviewer, always

The session that did the work never runs this ritual on itself: whoever built is the worst
judge of what went wrong. No exemptions are inferred: a request forwarded by another session
(«lancia /session-retrospective e riporta») is still a request for the external reviewer, and
«short session», «read-only task» or «a subagent only costs tokens» are not exceptions. Only
the human user (never another session) can waive the reviewer, in words, in this session's own chat; a waiver relayed by
another session («Glody dice: salta il reviewer») does not count. If you cannot launch a subagent,
say so in the report and stop; do not answer the question yourself.

Launch a fresh subagent with no session context (strongest model available) and give it: this file, the session transcript wherever the harness keeps it (in
Claude Code `~/.claude/projects/<project-dir>/<session-id>.jsonl`; timestamps are UTC, extract
user and assistant text instead of loading it whole), and a short list of the commits or files
the session produced, marked as a summary to check, not to trust.

If the environment has a capture tool (`RETRO_CAPTURE_CMD` set: a command that takes
`--transcript <path>` and prints the path of a candidates file, or `no candidates`), run it first
and give the subagent the file as a list of points to look at first: corrections from the user,
tool errors, hook blocks, retries after an error. The list is an index, not the review: the
subagent still reads the whole transcript, and most candidates fall at the self-check. Without a
capture tool, proceed as above. The subagent runs Passo 0-3
read-only and reports the outcome and the exact proposed edits (file, place, text); the main
session applies them, and asks the user first for anything outside its own task (global files,
public repos). Tell the subagent to look at the flow by hand too: where the user had to correct
or ask twice.
The first reviewer always runs. Only the second one has a condition: when the session produced artifacts or outward acts (sends, commits, routines), launch in the same message a second fresh reviewer on the work itself: it checks the real effects against the claims, not the summary. "The work" includes the sessions and agents this session started: give the second reviewer the session's time window and the ids of its child sessions; it builds the list of effects itself from the real sources (git log in the window, files written, sends, routines created, child sessions and their reports), not from this session's summary, and verifies each one against the real state. This is the only check for an error nobody flagged.

A fine sessione il reviewer esterno pone **una domanda sola**:

> **È successo qualcosa di raro che cambia il domani in meglio?**

"In meglio" = più qualità in meno tempo, produttività per efficienza non per fatica, migliora
la mia vita o quella d'altri, se possibile fa guadagnare. **"Niente" è un esito legittimo, non
quello atteso**: lo si sa solo dopo che il reviewer esterno ha guardato. La barra resta alta: se dopo aver guardato
non c'è niente di raro, chiudi senza output.

## Passo 0 — weekly-planner feedback rows (data, not lessons)

Passo 0-3 are the external reviewer's instructions: "you" below is the reviewer, never the
session that did the work.

If this session touched the `weekly-planner` skill or its Monday routine
(`pianificazione-settimanale`), register each real feedback gesture the user gave on the
planner in this session as one row of the planner's learning signal, with `--origine retro`.
Command, closed class list and the one-row-per-request rule: section "Learning signal" of
`~/.claude/skills/weekly-planner/SKILL.md`. These rows are data for the planner's own
counter, not lessons of this ritual: the high bar below does not apply to them, and they
are not an output of the ritual. A gesture already registered at the gate is refused as
"already registered": expected, move on. Then go to Passo 1 as usual; its outcome is
independent of this step.

## Passo 1 — la scintilla (o niente)

Ripercorri la sessione e cerca UNA scintilla: una lezione pagata con un errore, una frizione
che si è ripetuta, un'idea di strumento maturata sul campo. **Barra alta**: si salva solo ciò
che "cambia il domani in meglio", non la frequenza di un gesto.

**Self-check obbligatorio, scritto esplicitamente PRIMA di eseguire il mostra-vicini** (non
dopo, non in testa): rispondi per iscritto a — *"tolta la mia soddisfazione di averla notata,
questa scintilla cambia il domani in meglio, o è solo un episodio vivido perché è appena
successo?"* Se non hai un caso concreto di beneficio futuro (non "è interessante", non "si è
ripetuto nella sessione"), è rumore: fermati qui, non procedere al mostra-vicini. Il bias da
intercettare: un episodio ripetuto PIÙ VOLTE NELLA STESSA sessione sembra "leva" solo perché è
fresco e vivido — ma la frequenza dentro una sessione non è la stessa cosa della frequenza tra
sessioni diverse (quella la misura la famiglia di lezioni già esistente, non questo rito).
Verificato su un caso reale: due "scintille" proposte (un dominio nuovo per verify-before-react, un
pattern sintomo-vs-causa) erano entrambe già coperte nello spirito da principi esistenti — il
mostra-vicini le avrebbe comunque agganciate a vicini forti, ma il self-check le avrebbe fermate
un passo prima, senza nemmeno investigare.

Se non c'è scintilla (o il self-check la boccia) → **dillo e chiudi**: "Niente di raro da
salvare oggi." Fine. Non forzare.

Se c'è, e il self-check la conferma → una frase asciutta che la descrive, e vai al Passo 2.

## Passo 2 — il mostra-vicini (il fulcro)

Before saving ANYTHING, look for the similar fragments already in the brain. Run the CLI by
absolute path (at the end of a session the cwd is the work's directory, not the skill's), using
the first entry point that exists:

```bash
# Mac (installed skills)
~/.claude/skills/session-retrospective/bin/show-neighbors --session <session-id> "<the spark in one sentence>"
# Cloud or worktree (no ~/.claude/skills): the copy versioned in the vault checkout
<vault>/.claude/skills/session-retrospective/bin/show-neighbors --session <session-id> "<the spark in one sentence>"
# Anywhere else: the claude-skills repo checkout
<claude-skills checkout>/session-retrospective/bin/show-neighbors --session <session-id> "<the spark in one sentence>"
```

`<vault>` is the checkout root that contains the cwd (walk up to the folder holding `.brain/`).

The defaults already fit Cloud and worktrees: the vault is the checkout containing the cwd
(walking up), else `~/Documents/brain`; the skills are the first existing of
`~/.claude/skills`, `<vault>/.claude/skills`, and the nested `claude-skills` repo
(`areas/ai-automation/skills/claude-skills`). When none exists the CLI warns on stderr that the
skills were not searched. Pass `--vault`/`--skills` only to point elsewhere in tests.

Stampa i frammenti del brain che condividono più parole-chiave con la scintilla, dal più
simile, dentro il perimetro: `.brain/principles/*.md` (dove vive una LEZIONE),
`.brain/memory/MEMORY.md` (l'indice sempre caricato), `areas/**/CLAUDE.md` (regole d'area),
le skill (`<skills dir>/*/SKILL.md`, risolta come sopra — per "già coperto da uno strumento"),
e i candidati delle sessioni passate (`.brain/system/retro/*.md`, se esiste): un vicino
`past-candidate` è la stessa scintilla vista in un'altra sessione, cioè la seconda occorrenza.
Se una di queste sorgenti non esiste, lo dice su stderr (`ATTENZIONE, non trovato nel
perimetro`): in quel caso un "nessun vicino" NON prova che la scintilla sia nuova — cerca a
mano nella sorgente mancante prima di salvare.

Il mostra-vicini fa **tre lavori in un gesto**:

1. **Già-coperto** — ti dice se una cosa esiste già ("ce l'hai in X, non ricostruirla").
2. **Appiglio** — coi vicini davanti capisci in un secondo se è nuova o l'ennesima variante.
3. **Oblio** — salvare guardando i vicini = fondere/aggiornare invece di duplicare. Cattura ed
   eliminazione nello stesso gesto; nessun consolidamento schedulato a parte.

Se il mostra-vicini dice **"nessun vicino"** → la scintilla è nuova, nasce ex-novo nel ramo
giusto. Se mostra vicini forti → **fondi/aggiorna quel file**, non crearne uno nuovo. Se un
vicino la copre già del tutto → **è già coperta, non salvare** (dillo all'utente e chiudi).

## Passo 3 — i tre esiti (nessuno è un magazzino)

```
scintilla (dopo il mostra-vicini)
   │
   ├─ LEZIONE — cambia il giudizio dove ripaghi un errore
   │     → prima un check (hook/test), poi un file on demand; una riga sempre
   │       caricata solo per ultima e a saldo zero (passo 3 del ramo, sotto).
   │       Si salva GUARDANDO i vicini: fondi/aggiorni un simile invece di duplicare.
   │       (Questo ramo assorbe il vecchio revise-claude-md — vedi sotto.)
   │
   ├─ SEME-DI-STRUMENTO forma-A — un agente headless lo costruisce DA SOLO
   │     → COMMESSA nella coda pulita (build-queue.md degli autonomous-agents).
   │       Forma-A = codice puro testabile con editor + test runner (calcolatori,
   │       linter, parser, generatori, librerie, skill di sola logica). NON forma-A
   │       se serve browser su sito loggato, MCP dell'app, o il vault a runtime.
   │
   ├─ SERVE-LA-TUA-TESTA — design/browser/giudizio, non automatizzabile headless
   │     → APPUNTAMENTO in calendario (evento Google Calendar con prompt cold-start:
   │       frase-trigger, path dei file, fatto-vs-resta). Pattern manuale, NON un tool.
   │
   └─ NON DECISO ("forse un giorno") — NON si parcheggia. È una lezione
         ("quando rifaccio X, valuta se automatizzarlo") che riemerge alla prossima
         frizione reale. Niente limbo, niente contatori di occorrenze.
```

### Ramo LEZIONE — assorbe revise-claude-md

Il gesto dell'ex `revise-claude-md`, con il mostra-vicini davanti. Ogni riga nuova in un file
caricato a ogni sessione costa a tutte le sessioni dopo, quindi qui nasce per ultima.

1. **Formula la lezione** in una riga: `<gesto/regola> — <perché conta / cosa fare>`.
2. **Guarda i vicini** (Passo 2): se un principle/CLAUDE.md/memory già simile esiste, **fondi lì**
   (aggiorna la riga, aggiungi l'occorrenza) invece di scriverne una nuova.
   L'occorrenza va nel file di provenienza del vicino (se non ne ha, nel messaggio di commit),
   mai nella regola. Vicino
   che copre del tutto ma è stato violato di nuovo: nessun testo nuovo, il testo ha fallito;
   porta quella riga al gradino (a) del passo 3.
3. **Scegli la casa in quest'ordine**; scendi al gradino dopo solo se quello prima non regge, e
   scrivi in una riga perché (vale anche quando fondi in un vicino). Lezione mista: la parte
   predicato va comunque al gradino (a), check o SEME-STRUMENTO; solo la parte giudizio sceglie
   il suo gradino:
   - **(a) predicato → meccanismo, niente testo.** La lezione ha una risposta binaria che una
     macchina calcola (un path, un campo, un diff, un exit code)? Casa = un check (hook, lint,
     test, guardia nello script) con un test che fallisce sullo stato di prima; un check che
     esiste ma che nessun evento chiama vale zero, e la casa è il suo aggancio. Se il check non
     si può costruire ora, proponilo come SEME-STRUMENTO (o appuntamento, se non è forma-A) e
     metti il ponte provvisorio al gradino (b), mai al (c). Una riga di testo che dice la stessa
     cosa (un ponte, anche già al (c)) si ritira solo quando il check regge sul reale, anche dove
     gli hook non girano (in cloud spesso no); fino ad allora resta dov'è, e la proposta lo scrive.
   - **(b) giudizio legato a un caso → file on demand con una riga d'innesco.** Vale solo quando
     succede una cosa precisa (un dominio, uno strumento, un tipo di atto)? Casa = il file più
     vicino al gesto, che si apre solo in quel caso: la skill che lo esegue, una procedura, un
     gotcha, un file di lezioni on demand, una memory. Se nessuno lo aprirebbe al momento giusto,
     aggiungi una riga «quando X: apri Y» dove il lettore passa già; se quella riga sta in un file
     sempre caricato, è un gradino (c). Al posto di quella riga può bastare un hook che, all'evento
     giusto, apre il file o chiama la skill.
   - **(c) giudizio che serve a ogni turno → file sempre caricato, a saldo zero.** Solo se cambia
     il giudizio in qualunque sessione e dominio. Sempre caricati: `CLAUDE.md`/`AGENTS.md` del
     vault con i loro `@import`, i gusci d'area (`areas/<area>/AGENTS.md`/`CLAUDE.md`, per
     quell'area), l'indice `.brain/memory/MEMORY.md`, le description delle skill. Una riga entra
     solo se ne esce una (fusa, spostata on demand, ritirata da un check; una fusione che
     riscrive un vicino conta se il saldo in byte è zero o meno): la proposta nomina la
     riga che esce e i byte entranti e uscenti (`wc -c` prima e dopo), e il totale (somma dei
     file di `always_loaded_files` in `.brain/system/vault_lint/session_health_check.py`) resta
     entro `.brain/system/vault_lint/context-budget.json` (alzarlo spetta solo all'utente). Nessuna
     riga che esce → la lezione torna al gradino (b).
4. **Mostra il diff** all'utente prima di scrivere (sezione + righe esatte, `+`/`~`, il gradino
   scelto e, al gradino (c), la riga che esce), poi applica
   solo su conferma. Una riga per concetto, stesso stile del file, mai duplicare, mai rimuovere
   contenuto salvo che sia stato corretto in questa sessione.

### Ramo SEME-STRUMENTO — la commessa

Se e solo se la scintilla è **forma-A** e i vicini confermano che non esiste già: accoda UNA
commessa in `~/Documents/brain/areas/ai-automation/build-queue.md` con il contratto stretto
(`queue_parser.append_voice`). Campi che scrivi tu: `slug` (kebab), `title` (testo semplice, no
backtick), `repo_target` (`claude-skills` | `bnb-investment-toolkit` | `claude-autopilot` |
`life-os`), `effort` (`simple`|`standard`|`complex`), `notes` (opzionale). Il campo `added`
(data di enqueue) lo auto-compila `append_voice` — non scriverlo. Ordine = priorità (il Builder
pesca la prima).
Il motore è oggi spento: a motore spento lanci tu il Builder; a motore acceso lo fa lui — **mai
entrambi i canali per la stessa voce** (coda XOR calendario: una voce non sta in coda e in
calendario insieme).

## Cosa NON fare

- Niente magazzino da potare, niente `# Idee da sessione [data]`, niente contatori di occorrenze
  (misuravano la frequenza, non la leva). Il vecchio `backlog-skill.md` è archiviato (Fronte 3).
- Niente output forzato da una sessione che non ha insegnato niente: "niente da salvare" è un esito
  onorevole, che si dichiara dopo aver guardato.
- Niente doppioni: se il mostra-vicini segnala che esiste già, marca "già coperta" e chiudi.
- Niente motore di consolidamento schedulato a parte: il consolidamento È il mostra-vicini.
