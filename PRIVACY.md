# typ/e · Privacy / Datenschutz

**English** · [Deutsch](#deutsch)

typ/e runs an AI model **completely on your phone**. It has no server of its own, no account, no analytics and no tracking.

## What leaves your phone

| When | Connection to | What is sent |
|---|---|---|
| Visiting the website | `type.lab.sycore.dev` (Cloudflare) | A normal web request. Cloudflare may log technical data such as your IP address. The page loads nothing from other servers. |
| Installation | `type-sy.pages.dev` (Cloudflare Pages) | A normal web request to download the installer and the app. Cloudflare may log technical data such as your IP address. |
| Installation | Termux package servers | Download of the packages `llama-cpp`, `jq`, `curl`. |
| First start | Hugging Face (`huggingface.co`) | Download of the AI model (Gemma 4 by Google, Apache 2.0 license). Hugging Face may log technical data such as your IP address. |
| `/update` or `syc --update` | `type-sy.pages.dev` (Cloudflare Pages) | Check for a new version and download it. Only when you start it. |

## What never leaves your phone

- Everything you type and every answer of the AI.
- Your chats, templates and settings. They are stored in `~/.syc` inside Termux.
- Files you save with `/save` stay in the folder you chose.

The AI model runs in Termux with `llama.cpp` and listens only on `127.0.0.1` (your phone itself). Other devices in your network cannot reach it.

## Optional phone features

- `/copy` uses the Android clipboard, `/share` the Android share menu. Other apps can read what you copy or share there.
- The status line reads the battery temperature and the battery level via `termux-battery-status`. These values are only shown on the screen and used for the heat protection, they are not stored or sent.

## Deleting everything

- `/reset` deletes settings, chats or models.
- `syc --uninstall` removes the app and, if you want, all data and models.

## Contact

Responsible and contact: see the legal notice at https://sycore.dev/legal

---

## Deutsch

typ/e führt ein KI-Modell **vollständig auf deinem Handy** aus. Es gibt keinen eigenen Server, kein Konto, keine Statistik und kein Tracking.

### Was dein Handy verlässt

| Wann | Verbindung zu | Was gesendet wird |
|---|---|---|
| Aufruf der Webseite | `type.lab.sycore.dev` (Cloudflare) | Eine normale Web-Anfrage. Cloudflare kann technische Daten wie deine IP-Adresse protokollieren. Die Seite lädt nichts von fremden Servern. |
| Installation | `type-sy.pages.dev` (Cloudflare Pages) | Eine normale Web-Anfrage, um Installer und App zu laden. Cloudflare kann technische Daten wie deine IP-Adresse protokollieren. |
| Installation | Termux-Paketserver | Download der Pakete `llama-cpp`, `jq`, `curl`. |
| Erster Start | Hugging Face (`huggingface.co`) | Download des KI-Modells (Gemma 4 von Google, Lizenz Apache 2.0). Hugging Face kann technische Daten wie deine IP-Adresse protokollieren. |
| `/update` oder `syc --update` | `type-sy.pages.dev` (Cloudflare Pages) | Prüfen auf eine neue Version und Download. Nur wenn du es startest. |

### Was dein Handy nie verlässt

- Alles, was du schreibst, und jede Antwort der KI.
- Deine Chats, Vorlagen und Einstellungen. Sie liegen in `~/.syc` in Termux.
- Mit `/save` gespeicherte Dateien bleiben in dem Ordner, den du gewählt hast.

Das Modell läuft in Termux mit `llama.cpp` und ist nur unter `127.0.0.1` erreichbar (dein Handy selbst). Andere Geräte im Netz kommen nicht heran.

### Optionale Handy-Funktionen

- `/copy` nutzt die Android-Zwischenablage, `/share` das Android-Teilen-Menü. Andere Apps können lesen, was du dort hineinlegst.
- Die Statuszeile liest Akku-Temperatur und Ladestand über `termux-battery-status`. Die Werte werden nur angezeigt und für den Hitzeschutz genutzt, nicht gespeichert und nicht gesendet.

### Alles löschen

- `/reset` löscht Einstellungen, Chats oder Modelle.
- `syc --uninstall` entfernt die App und auf Wunsch alle Daten und Modelle.

### Kontakt

Verantwortlich und Kontakt: siehe Impressum unter https://sycore.dev/legal
