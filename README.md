# Fanta Mondiale 2026 — guida completa

App web (PWA) per i pronostici tra i 5 amici, con **dati condivisi in tempo reale**.
Niente Node, niente compilazione: è un solo file `index.html`.

- **Database condiviso** → Supabase (gratis)
- **Sito online** → GitHub Pages (gratis) — *oppure* puoi semplicemente aprire il file in locale per provarlo
- **Fairness** → ogni partecipante ha un PIN di 4 cifre; i pronostici si bloccano al calcio d'inizio e quelli altrui restano nascosti (🔒) fino ad allora.

I file:
| File | A cosa serve |
|---|---|
| `index.html` | L'app (qui dentro incollerai i 2 valori di Supabase) |
| `schema.sql` | Da incollare in Supabase per creare le tabelle |
| `manifest.webmanifest` | Per l'icona sulla schermata Home |
| `icon-192.png`, `icon-512.png` | Icone (facoltative: vedi nota in fondo) |

---

## PARTE A — Supabase (il database), per filo e per segno

### Passo 1 — Crea l'account
1. Vai su **https://supabase.com** e clicca **Start your project** / **Sign in**.
2. Accedi con GitHub o con email. È gratuito (piano *Free*).

### Passo 2 — Crea il progetto
1. Clicca **New project**.
2. **Name**: `fanta-mondiale` (un nome qualsiasi).
3. **Database Password**: scrivine una e **salvala** da qualche parte (serve solo a Supabase, non all'app).
4. **Region**: scegli **West EU (Ireland)** o **Central EU (Frankfurt)** — vicino all'Italia.
5. Clicca **Create new project** e aspetta ~1 minuto che diventi pronto.

### Passo 3 — Crea le tabelle (con lo script già pronto)
1. Nel menu a sinistra apri **SQL Editor**.
2. Clicca **+ New query**.
3. Apri il file `schema.sql` di questa cartella, **copia tutto** e **incolla** nell'editor.
4. Clicca **Run** (in basso a destra). Deve comparire *Success*.
   - Per verificare: menu **Table Editor** → devi vedere 3 tabelle: `players`, `matches`, `predictions`.

### Passo 4 — Prendi le 2 chiavi e mettile nell'app
1. Nel menu a sinistra: **Project Settings** (l'ingranaggio) → **API**.
2. Copia questi due valori:
   - **Project URL** → es. `https://abcdxyz.supabase.co`
   - **Project API keys → `anon` `public`** → una stringa lunga che inizia con `eyJ...`
   > ⚠️ Usa SOLO la chiave **anon public**. NON la `service_role` (quella è segreta).
3. Apri `index.html` con un editor di testo e trova, in alto, queste righe:
   ```html
   window.SUPABASE_URL  = "INCOLLA_QUI_PROJECT_URL";
   window.SUPABASE_ANON = "INCOLLA_QUI_ANON_KEY";
   ```
   Sostituisci i due testi tra virgolette con i tuoi valori. Esempio:
   ```html
   window.SUPABASE_URL  = "https://abcdxyz.supabase.co";
   window.SUPABASE_ANON = "eyJhbGciOiJIUzI1NiIsIn...";
   ```
4. Salva il file.

### Passo 5 — Prova subito in locale
Fai doppio clic su `index.html`: si apre nel browser. Se vedi le schede **Partite / Classifica / Regole**, il database è collegato. Aggiungi una partita di prova: se la ritrovi anche riaprendo la pagina, **funziona**. ✅
(Se vedi "Manca la configurazione" → torna al Passo 4: i valori non sono stati incollati bene.)

---

## PARTE B — Pubblicare online con GitHub Pages (il link da mandare nel gruppo)

> Così ognuno apre lo stesso link dal proprio telefono. In alternativa puoi usare Netlify Drop (trascini la cartella) o Vercel: il funzionamento è identico, cambia solo l'hosting.

### Passo 6 — Crea il repository
1. Vai su **https://github.com** e accedi.
2. Clicca **+ → New repository**.
3. **Repository name**: `fanta-mondiale`. Lascialo **Public**. Clicca **Create repository**.

### Passo 7 — Carica i file
Modo facile (senza comandi):
1. Nel repository appena creato clicca **Add file → Upload files**.
2. Trascina **tutti i file** della cartella `fanta-mondiale` (l'`index.html` già modificato con le tue chiavi, `manifest.webmanifest`, le icone).
3. In basso clicca **Commit changes**.

### Passo 8 — Attiva GitHub Pages
1. Nel repository: **Settings → Pages** (menu a sinistra).
2. Alla voce **Build and deployment → Source** scegli **Deploy from a branch**.
3. **Branch**: `main`, cartella `/ (root)`. Clicca **Save**.
4. Aspetta ~1 minuto: in cima alla pagina comparirà il link pubblico, tipo:
   `https://tuonome.github.io/fanta-mondiale/`
5. Apri quel link → è la tua app online. **Mandalo nel gruppo WhatsApp.** 🎉

### Passo 9 — Installarla come "app" sul telefono
- **iPhone (Safari)**: apri il link → tasto Condividi → **Aggiungi a Home**.
- **Android (Chrome)**: apri il link → menu ⋮ → **Installa app / Aggiungi a schermata Home**.
Comparirà un'icona come una vera app, a schermo intero.

---

## Come si gioca (riassunto)
1. Ognuno apre il link, tocca il **proprio nome** in alto e sceglie il suo **PIN** (la prima volta).
2. Qualcuno aggiunge la **partita** con squadre e **calcio d'inizio**.
3. Ognuno, entro il calcio d'inizio, salva **il proprio** pronostico (gli altri non lo vedono finché la partita non inizia).
4. A fine gara si inserisce il **risultato**: i punti e la **classifica** si aggiornano per tutti in tempo reale.
5. Nel tab **Vincitore** ognuno indica la squadra che pensa vincerà il Mondiale (le scelte altrui sono nascoste 🔒 finché non salvi la tua). A Mondiale finito si scrive la **squadra campione** e chi l'aveva indovinata prende **+5** in classifica, in automatico.

### Punteggi
- **+3** risultato esatto · **+1** segno 1/X/2 · **0** sbagliato (i punti partita non si sommano)
- **+5** a chi indovina il **vincitore del Mondiale**

---

## Domande frequenti

**Posso modificare i nomi dei 5 partecipanti?**
Sì: in `index.html` cambia la riga `const PLAYERS = [...]`.

**È sicuro mettere la chiave `anon` nel file pubblico?**
Sì, la `anon public` è fatta per stare nel browser. La protezione di base è data dal fatto che il link è privato (lo conoscete solo voi) e dal PIN. È adatto a un gioco fra amici, non a dati sensibili. Non mettere MAI la chiave `service_role`.

**Quanto costa?**
Zero, per questo uso. Supabase Free e GitHub Pages bastano ampiamente per 5 persone.
> Nota Supabase Free: un progetto inattivo per ~1 settimana va "in pausa". Basta riaprirlo dalla dashboard (un clic) per risvegliarlo. Durante il Mondiale, con uso quotidiano, non succede.

**Le icone `icon-192.png` / `icon-512.png` non ci sono.**
L'app funziona lo stesso. Per avere l'icona personalizzata, crea due PNG quadrati (192×192 e 512×512) con la coppa 🏆 o quello che vuoi e mettili nella cartella con quei nomi. Senza, il telefono userà un'icona generica.

**Voglio cambiare i punteggi (es. +2 invece di +1).**
In `index.html` cambia `EXACT_POINTS`, `SIGN_POINTS` e `CHAMP_POINTS` (vincitore Mondiale) in alto.
