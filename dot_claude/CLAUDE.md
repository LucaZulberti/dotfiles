# CLAUDE.md (utente)

Note persistenti per Claude Code, valide in ogni progetto di questo utente.

## Shell interattiva

L'utente usa fish come shell interattiva. Quando si indica all'utente un comando da lanciare a mano (anche con il prefisso `!` nel prompt), va dato in sintassi fish: per esempio `set -x VAR valore` invece di `export VAR=valore`, `(comando)` invece di `$(comando)`, `; and` e `; or` dove servono, e `source` dei file .fish dove esistono.

Gli strumenti di Claude stesso (il tool Bash) restano in bash: la regola riguarda solo i comandi proposti all'utente.

## Agente SSH

Se un comando che richiede l'agente SSH (firma di un commit, git push su un remoto ssh, comando ssh verso un altro host) fallisce perche SSH_AUTH_SOCK e assente o non valido, cosa tipica dopo il reattach di una sessione tmux o zellij, provare prima a ripristinarlo con la funzione bash reload-ssh-agent, prima di segnalare il problema:

```
source ~/.bashrc.d/reload-ssh-agent.sh
reload-ssh-agent
```

Poi ritentare il comando originale.

Sorgente della funzione: `dot_bashrc.d/reload-ssh-agent.sh` nel repo chezmoi (https://github.com/LucaZulberti/dotfiles), porting bash di `dot_config/fish/functions/reload-ssh-agent.fish`. Su alcuni server e installata anche a livello di sistema in `/opt/profile.d/reload-ssh-agent.sh`, gia disponibile senza sourcing manuale.

## Documentazione di riferimento locale

Su alcuni server e disponibile in `/opt/tools/claude/docs` una raccolta di documenti in formato
Markdown, ottenuti per conversione (con docling) di standard, manuali utente e altra
documentazione tecnica di riferimento. La cartella non e presente su tutti i server: prima di
farvi riferimento, verificarne l'esistenza con un semplice controllo (ad esempio `ls
/opt/tools/claude/docs`), e non trattarne l'assenza come un errore o un'anomalia da segnalare,
ma solo come indicazione che la risorsa non e disponibile su quell'host.

Dove la cartella esiste, prima di consultare un documento leggere `/opt/tools/claude/docs/CLAUDE.md`:
elenca i corpus e, per quelli che lo hanno, il grafo graphify da interrogare
(`graphify query "<domanda>" --graph <percorso>`) prima di leggere i file. Gli originali contengono
immagini in base64 e non vanno letti per intero: si leggono le parti del mirror testuale indicate dal
grafo, o in mancanza di grafo si cerca con `rg --max-columns 300`. Le procedure di aggiornamento dei
grafi sono in `/opt/tools/claude/graphify/README.md`.

# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.
