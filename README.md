# typ/e

**Local AI chat for Termux on Android** · by s/c ([sycore.dev](https://sycore.dev))

Runs Google's Gemma 4 model completely on your phone with [llama.cpp](https://github.com/ggml-org/llama.cpp). No account, no cloud, no tracking.

[Deutsch weiter unten](#deutsch) · [Privacy / Datenschutz](PRIVACY.md) · [Legal notice / Impressum](https://sycore.dev/legal)

```
  ┌─────────────┐
  │    typ/e    │  local AI · v0.3.0
  └─────────────┘  by s/c · sycore.dev
```

## Install

In [Termux](https://play.google.com/store/apps/details?id=com.termux):

```
curl -fsSL https://type-sy.pages.dev/install.sh | bash
```

Then start with `syc`. On the first start the model is downloaded once from Hugging Face (Wi-Fi recommended). Website: [https://type.lab.sycore.dev](https://type.lab.sycore.dev)

Want to read the installer first? Open [https://type-sy.pages.dev/install.sh](https://type-sy.pages.dev/install.sh). The whole app is one readable file: [https://type-sy.pages.dev/syc](https://type-sy.pages.dev/syc).

## Features

- Formatted answers: headings, **bold**, *italic*, lists, check boxes, tables, code blocks, folder trees
- Status line: ready / thinking / writing / no output, speed, free RAM, battery temperature and level
- Heat and RAM protection: short pauses when the battery gets hot, stop when it gets too hot or RAM runs out
- `/copy`, `/copy code`, `/share`, `/save` (Markdown file)
- Saved chats you can continue (`/chats`)
- Templates (`/t`): translator, e-mail, summarize, explain simply, proofread, code help, brainstorming, plus your own
- Settings (`/settings`): AI name, answer language, base instruction, answer length, thinking on/off, model, creativity, memory, app language (German/English)
- `/reset`, `/update`, `syc --uninstall`

## Requirements

| | |
|---|---|
| Phone | Android, 64-bit ARM (aarch64) |
| RAM | about 6 GB or more (small model), 10 GB or more for the better model |
| Storage | 3 to 5 GB for the model |
| App | Termux. Copy, share and battery info work in the Google Play version of Termux directly; the F-Droid version needs the Termux:API app for them. |

| Model | Download | Chosen automatically |
|---|---|---|
| Gemma 4 E2B | 2.8 GB | under about 10 GB RAM |
| Gemma 4 E4B | 4.6 GB | from about 10 GB RAM |

Speed depends on the phone. On a Pixel 10 the E4B model writes about 6 to 7 tokens per second while Termux is in front. Android slows Termux down a lot when it is in the background.

## Limits

- The models are small. Answers can be wrong. Check important facts.
- Gemma has safety rules built in by Google; they cannot be switched off in this app.
- Real graphics or diagrams cannot be shown in a terminal, only text diagrams.

## License

The app: [Apache License 2.0](LICENSE), provided "as is", without warranty or liability (sections 7 and 8 of the license). The Gemma 4 models are published by Google under the Apache 2.0 license and are downloaded directly from Hugging Face, not from this repository.

---

## Deutsch

**Lokaler KI-Chat für Termux auf Android**, von s/c. Führt Googles Gemma-4-Modell komplett auf dem Handy aus. Kein Konto, keine Cloud, kein Tracking.

### Installieren

In Termux:

```
curl -fsSL https://type-sy.pages.dev/install.sh | bash
```

Danach mit `syc` starten. Beim ersten Start wird das Modell einmalig von Hugging Face geladen (am besten im WLAN). Den Installer kannst du vorher lesen: [https://type-sy.pages.dev/install.sh](https://type-sy.pages.dev/install.sh).

### Funktionen

Formatierte Antworten, Statuszeile mit Zustand, Geschwindigkeit, RAM und Akku-Temperatur, Hitze- und RAM-Schutz, Kopieren, Teilen und Speichern, gespeicherte Chats, Vorlagen, Einstellungen (Name, Antwortsprache, Grundanweisung, Länge, Nachdenken, Modell, Kreativität, Gedächtnis, App-Sprache), Reset, Update, Deinstallation. Alle Befehle: `/help`.

### Grenzen

Die Modelle sind klein, Antworten können falsch sein. Wichtiges bitte prüfen. Datenschutz: [PRIVACY.md](PRIVACY.md) · Impressum: [https://sycore.dev/legal](https://sycore.dev/legal)

### Lizenz

[Apache License 2.0](LICENSE). Die Software wird ohne Gewährleistung und ohne Haftung bereitgestellt (Abschnitte 7 und 8 der Lizenz).
