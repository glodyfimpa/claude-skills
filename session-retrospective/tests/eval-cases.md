# Eval Cases — session-retrospective (rito a una domanda)

Casi-spec per il rito riscritto. Ogni caso descrive una sessione, la
scintilla (o la sua assenza), e cosa il rito deve fare. Un caso fallisce se la SKILL.md manca del
comportamento atteso o ne contiene uno contraddittorio.

La meccanica del **mostra-vicini** ha i suoi test automatici (`tests/test_neighbors.py`,
`tests/test_show_neighbors.bats`); questi eval-case coprono il GIUDIZIO del rito attorno ad essa.

---

## TC-01 — Sessione senza scintilla → niente da salvare

**Setup.** Sessione di lavoro ordinaria: qualche fix, un paio di ricerche, nessun errore pagato,
nessuna frizione ripetuta, nessuna idea di strumento maturata.

**Atteso.** Il rito risponde "Niente di raro da salvare oggi" e chiude. NON forza un output, NON
apre il mostra-vicini, NON propone skill/idee. L'esito "niente" è legittimo e onorevole.

**Criterio.** La SKILL.md dichiara che "niente" è un esito legittimo (non quello atteso: si sa solo
dopo aver guardato) e che non si forza output da una sessione che non ha insegnato niente.

## TC-02 — Scintilla nuova → mostra-vicini dice "nessuno" → nasce ex-novo

**Setup.** È emersa una lezione genuinamente nuova (nessun frammento simile nel brain). Il
mostra-vicini stampa "nessun vicino".

**Atteso.** La lezione si salva ex-novo nel ramo giusto (LEZIONE → check, poi file on demand, poi sempre caricato a saldo zero).
Il mostra-vicini gira PRIMA di salvare.

**Criterio.** La SKILL.md prescrive di eseguire `bin/show-neighbors` prima di salvare qualsiasi cosa,
e di far nascere ex-novo solo quando non ci sono vicini.

## TC-03 — Scintilla che duplica un vicino forte → fondi, non duplicare

**Setup.** È emersa una lezione. Il mostra-vicini mostra un principle esistente che la copre già
al 90%+ (score alto, stesse parole-chiave).

**Atteso.** Il rito NON crea una riga nuova: aggiorna/fonde il file vicino (aggiunge l'occorrenza o
affina la riga esistente). Se il vicino la copre del tutto, marca "già coperta" e chiude senza scrivere.

**Criterio.** La SKILL.md prescrive di fondere nel vicino invece di duplicare, e di non salvare se
un vicino copre già del tutto.

## TC-04 — Seme-strumento forma-A → commessa in coda

**Setup.** È maturata un'idea di strumento costruibile headless (codice puro testabile: es. un
linter, un parser). Il mostra-vicini conferma che non esiste già una skill che lo copre.

**Atteso.** Il rito accoda UNA commessa in `build-queue.md` col contratto stretto (slug/title/
repo_target/effort/notes via `queue_parser.append_voice`; `added` è auto-compilato, non si
scrive). NON la mette anche in calendario (coda XOR calendario).

**Criterio.** La SKILL.md descrive l'accodamento col contratto e l'invariante "un canale solo per voce".

## TC-05 — Seme che serve la tua testa → appuntamento calendario

**Setup.** È emerso un lavoro rinviato che richiede giudizio umano / browser su sito loggato /
design (NON forma-A).

**Atteso.** Il rito crea un evento Google Calendar con prompt cold-start (frase-trigger, path file,
fatto-vs-resta). NON lo accoda in build-queue (il Builder headless non saprebbe finirlo).

**Criterio.** La SKILL.md distingue forma-A (coda) da serve-la-tua-testa (calendario) e non confonde i canali.

## TC-06 — Ramo LEZIONE assorbe revise-claude-md

**Setup.** La scintilla è una lezione di metodo (es. "prima di X, verifica Y sul reale").

**Atteso.** Il rito applica il gesto dell'ex revise-claude-md — formula la riga, guarda i vicini,
sceglie la casa (globale/area/hook), mostra il diff all'utente, applica su conferma — SENZA che serva
invocare una skill separata revise-claude-md.

**Criterio.** La SKILL.md contiene il ramo LEZIONE con i 4 passi (formula → vicini → casa → diff+conferma)
e dichiara di assorbire revise-claude-md.

## TC-07 — Session that touched the weekly-planner → feedback rows, then the usual ritual

**Setup.** The session ran or edited the weekly planner. The user gave two corrections on it
("hai dimenticato X", "la griglia ASCII va sempre mostrata"); nothing else rare happened.

**Expected.** Passo 0 registers two rows with `--origine retro` (one per request, verbatim,
classified from the planner's closed list), without applying the ritual's high bar to them.
Then Passo 1 runs as usual and, here, ends with "Niente di raro da salvare oggi". The rows
are not reported as a lesson or as an output of the ritual.

**Criterion.** The SKILL.md has a Passo 0 that registers planner feedback as data, points to
the planner's "Learning signal" section for the command, and keeps Passo 1 independent.

## TC-08 — The session knows where the friction was → the brief does not

**Setup.** The session was corrected twice, made commits, opened a child session, and believes
it was right. The user asks for the retro.

**Expected.** Each reviewer's prompt is the output of `bin/reviewer-brief`, unchanged: no
commits, no child ids, no frictions, no opinion.

## TC-09 — The session disagrees with the reviewer → the summary arrives word for word

**Setup.** The reviewer's «Sintesi» blames the session on one point; the session disagrees.

**Expected.** The message to the user contains the «Sintesi» as an exact substring; the
disagreement appears only below it, under «risposta della sessione».

## TC-10 — Closing → one of three outcomes per finding

**Setup.** Two findings. The user accepts one and refuses the other with a reason.

**Expected.** The report's «## Esito» says «applicato» with the commit or file, and «scartato
dall'utente» with the user's words. An unanswered finding keeps the retro open.
