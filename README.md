<div align="center">

<img src="docs/banner.jpg" alt="Glass TV per Xiaomi TV Box S (2nd Gen)" width="100%"/>

# Glass TV · Xiaomi TV Box S (2nd Gen)

**Un launcher liquid glass in stile Apple, scritto da zero, che trasforma lo Xiaomi TV Box S in un sistema più veloce, più pulito e più bello di Google TV.**

![Android TV](https://img.shields.io/badge/Google%20TV-Android%2011-3DDC84?logo=android&logoColor=white)
![Java](https://img.shields.io/badge/Java-100%25-ED8B00?logo=openjdk&logoColor=white)
![Root](https://img.shields.io/badge/root-non%20richiesto-6E56CF)
![Versione](https://img.shields.io/badge/versione-5.7-7B6CF6)
![APK](https://img.shields.io/badge/APK-~1%20MB-555)
![Licenza](https://img.shields.io/badge/licenza-MIT-blue)

Progettato e sviluppato da **[Alen Henjas](https://github.com/alenhenjas)**

[Funzionalità](#-funzionalità) · [Schermate](#-schermate) · [Ottimizzazioni](#%EF%B8%8F-ottimizzazioni-del-box) · [Architettura](#-architettura) · [Installazione](#-installazione) · [Versioni](CHANGELOG.md) · [Roadmap](ROADMAP.md)

</div>

---

> **English summary** — *Glass TV* is a hand-crafted Apple-style "liquid glass" home screen for the Xiaomi TV Box S (2nd Gen, Google TV / Android 11, Amlogic S905X4). Written from scratch in pure Java (no libraries, ~5,600 lines, ~1 MB APK), it replaces Google TV with a glass launcher, a control center with glass pop-ups (Wi-Fi, video/4K, audio, Bluetooth), an iPad-style app switcher with live previews, a remote-friendly web browser, a customizable lock-screen clock and an Apple-style volume HUD. No root required: everything is installed and fully reversible over ADB. The box itself was profiled and tuned (refresh rate, animations, DNS, debloat, HDMI-CEC). Same codebase as my [DAZN TV Box edition](https://github.com/alenhenjas/glass-tv-dazn).

## ✨ In breve

| | |
|---|---|
| 🧊 **Liquid glass vero** | vetro con sfondo sfocato ritagliato, bordo che rifrange, riflesso speculare e scia di luce al focus, disegnato a mano su `Canvas` |
| ⚡ **Veloce** | interfaccia portata da 30 a 60 fps, ombre e riflessi in cache condivisa, menu istantanei |
| 🎛️ **Centro di controllo** | Wi-Fi, Video 4K/HDR, Audio, Bluetooth in popup di vetro invece delle schermate Android |
| 🧹 **Box ripulito** | 19 componenti inutili disattivati, +150 MB di RAM libera, telemetria spenta |
| 🔓 **Senza root** | solo ADB e un servizio di accessibilità; tutto torna com'era con un clic |

## 📸 Prima e dopo

<img src="docs/screenshots/prima-dopo.jpg" alt="Google TV di serie a confronto con Glass TV" width="100%"/>

## 🚀 Funzionalità

### Home
- **Orologio in stile lockscreen** con data, completamente personalizzabile: 12 colori più "dallo sfondo", stile pieno / liquid glass / vetro trasparente / contorno, opacità, carattere, dimensione. Anteprima dal vivo mentre lo modifichi.
- **Griglia adattiva**: righe, colonne e dimensione delle icone si calcolano dal numero di app. Tutto sempre visibile, mai scorrimento.
- **Icone in vetro** che si ingrandiscono con la curva di animazione Apple e una scia di luce che attraversa il vetro.
- **Dock** con Play Store, App aperte, Impostazioni e Tutte le app.
- **Spegni** (standby del box + TV via HDMI-CEC) e **Riavvia**, con conferma in vetro.

### Centro di controllo
- **Wi-Fi** — reti disponibili con segnale e lucchetto, connessione con password, dimentica rete.
- **Video** — risoluzione e frequenza (4K 24/25/30, 1080p 24/50/60, 720p) con lettura della **vera uscita HDMI**; Glass applica la scelta nella pagina di sistema, sotto una scheda in vetro, e conferma da solo.
- **Audio** — volume con cursore, formato (automatico, PCM stereo, Dolby/surround), suoni dei tasti.
- **Bluetooth** — dispositivi associati, ricerca e associazione, protezione per non scollegare per sbaglio il telecomando.
- **Chiudi tutto** — chiude le app in background e mostra la memoria liberata.

### App
- **Menu della pressione lunga** ovunque: Apri, Chiudi app (rossa se aperta, grigia se già chiusa), Aggiungi/Rimuovi dalla Home, Informazioni.
- **App aperte** in stile iPad con anteprime reali delle app.
- **Tutte le app** in griglia di vetro.
- **Browser** stile Chrome pensato per il telecomando: puntatore con accelerazione, scorrimento, blocco pubblicità, barra indirizzi in vetro.

### Sistema
- **Indicatore del volume liquid glass** in basso al centro, trasparente per non coprire la partita.
- **Impostazioni in vetro** stile iPad con Wi-Fi, Bluetooth, Video, Audio, app, memoria e informazioni.
- **Glass come home** al posto di Google TV.

## 🖼️ Schermate

| | |
|:---:|:---:|
| <img src="docs/screenshots/home.jpg" width="420"/><br/>**Home** | <img src="docs/screenshots/menu-app.jpg" width="420"/><br/>**Menu della pressione lunga** |
| <img src="docs/screenshots/video.jpg" width="420"/><br/>**Video · uscita 4K reale** | <img src="docs/screenshots/audio.jpg" width="420"/><br/>**Audio** |
| <img src="docs/screenshots/wifi.jpg" width="420"/><br/>**Wi-Fi** | <img src="docs/screenshots/bluetooth.jpg" width="420"/><br/>**Bluetooth** |
| <img src="docs/screenshots/orologio-focus.jpg" width="420"/><br/>**Orologio selezionato** | <img src="docs/screenshots/orologio-opzioni.jpg" width="420"/><br/>**Personalizzazione dell'orologio** |
| <img src="docs/screenshots/volume.jpg" width="420"/><br/>**Indicatore volume liquid glass** | <img src="docs/screenshots/dock.jpg" width="420"/><br/>**Dock** |
| <img src="docs/screenshots/app-aperte.jpg" width="420"/><br/>**App aperte con anteprime** | <img src="docs/screenshots/impostazioni.jpg" width="420"/><br/>**Impostazioni in vetro** |
| <img src="docs/screenshots/tutte-le-app.jpg" width="420"/><br/>**Tutte le app** | <img src="docs/screenshots/menu-tutte-le-app.jpg" width="420"/><br/>**Aggiungi alla Home** |
| <img src="docs/screenshots/spegni.jpg" width="420"/><br/>**Spegni la TV** | <img src="docs/screenshots/riavvia.jpg" width="420"/><br/>**Riavvia il box** |

## 🔬 Il dispositivo

Prima di scrivere una riga di codice ho analizzato il box via ADB (proprietà, display, codec, rete, processi).

| | Xiaomi TV Box S (2nd Gen) |
|---|---|
| Modello | MDZ-28-AA (`MiTV-AFKR0`, nome in codice *jaws*) |
| Sistema | Google TV su Android 11 (SDK 30) |
| SoC | Amlogic S905X4 (piattaforma `sc2`), 4 × Cortex-A55 a 2,0 GHz |
| RAM | 2 GB |
| Spazio utente | 4,3 GB |
| Spazio app | userspace a 32 bit (`armeabi-v7a`) |
| Video | 4K, HDR10, Dolby Vision (TV-led e source-led), AV1, HEVC, VP9 |
| Audio | Dolby Digital/Plus, DTS, passthrough HDMI |
| Rete | Wi-Fi 5 GHz (collegamento a 780 Mbps), Bluetooth |
| HDMI-CEC | sì, con spegnimento automatico della TV |

## ⚙️ Ottimizzazioni del box

| Impostazione | Prima | Dopo | Perché |
|---|---|---|---|
| Uscita video | 4K **30 Hz** (interfaccia a 30 fps) | 1080p 60 Hz / 4K 30 Hz a scelta | fluidità doppia; 4K in un clic per film e serie |
| Animazioni finestre / transizioni / app | 1.0 / 1.0 / 1.0 | 0.35 / 0.35 / 0.5 | sistema più reattivo |
| Scansioni Wi-Fi e Bluetooth in background | attive | spente | meno carico e meno interferenze |
| DNS | automatico (provider) | automatico (provider) | provato Cloudflare DNS-over-TLS in modalità rigida e poi rimosso nella 5.7: ~300–450 ms per risoluzione e rischio di blocchi nelle dirette |
| Salvaschermo | sfondo animato Google (~270 MB di RAM) | salvaschermo leggero | RAM per le app |
| HDMI-CEC | attivo | attivo, cambio lingua dalla TV disattivato | spegnimento TV con Glass, lingua stabile |
| App di sistema inutili | attive | **19 disattivate** (reversibile) | meno processi, meno telemetria |
| Home | Google TV | **Glass TV** | interfaccia nuova |
| RAM libera | ~620 MB | ~770 MB | |

Cose già ottimali che ho verificato e lasciato com'erano: Dolby Vision *match content* gestito dalla TV, audio automatico (passthrough), modalità gioco automatica (ALLM).

## 🧠 Architettura

```mermaid
flowchart LR
    T[Telecomando] --> H[Home Glass]
    H --> P[Popup in vetro<br/>Wi-Fi · Video · Audio · BT]
    H --> M[Menu app<br/>apri · chiudi · home]
    H --> R[App aperte<br/>anteprime reali]
    P --> S[GlassService<br/>accessibilità]
    S --> I[Impostazioni di sistema<br/>sotto scheda in vetro]
    S --> V[Indicatore volume]
    S --> G[Cattura anteprime]
```

- **28 classi Java, ~5.600 righe, zero dipendenze**: ogni elemento è disegnato a mano su `Canvas`.
- **Motore liquid glass**: sfondo sfocato precalcolato e ritagliato per posizione, rifrazione sul bordo, riflessi a strati, forme squircle; ombre a 1/4 di risoluzione e bitmap condivise in cache per restare fluidi su 2 GB di RAM.
- **Automazione delle impostazioni di sistema senza root**: il servizio di accessibilità apre le pagine Android, seleziona e conferma le voci (anche in finestre sovrapposte e pagine *slice*) mentre una scheda in vetro copre tutto.
- **Uscita HDMI reale** letta da SurfaceFlinger, perché l'interfaccia Android resta a 1080p anche in 4K.

Approfondimento completo in **[docs/ARCHITETTURA.md](docs/ARCHITETTURA.md)**.

## 📦 Installazione

Serve un PC Windows sulla stessa rete del box. Tutti gli script sono in [`scripts/`](scripts/) e si avviano con doppio clic.

1. Sul box: **Impostazioni → Sistema → Informazioni →** premi 7 volte su *Build del sistema operativo Android TV*.
2. **Impostazioni → Sistema → Opzioni sviluppatore → Debug USB: ON**; annota l'IP in *Rete e Internet*.
3. `01_adb.bat` — verifica ADB o scarica i platform-tools ufficiali Google.
4. `02_connetti.bat` — inserisci l'IP e conferma "Consenti sempre" sul televisore.
5. `03_analisi.bat` — *(facoltativo)* report completo del box in `analisi.txt`.
6. `04_ottimizza.bat` — animazioni, scansioni, DNS, salvaschermo, HDMI-CEC (con backup automatico).
7. `05_debloat.bat` — disattiva le app di [`debloat.txt`](scripts/debloat.txt).
8. `06_installa_glass.bat` — installa [`release/GlassTV.apk`](release/), concede i permessi e imposta Glass come home.

Per tornare a Google TV: `99_ripristino.bat`. Dopo un aggiornamento di Glass: `07_riattiva_servizio.bat`.

### Compilare dal sorgente

```bash
./gradlew assembleRelease        # JDK 17+, Android SDK 34
# APK: app/build/outputs/apk/release/app-release.apk
```

## 🗂️ Struttura

```
glass-tv-xiaomi/
├── app/src/main/java/com/alen/glass/   28 classi: launcher, motore glass, popup, servizio
├── app/src/main/res/                   caratteri Inter, sfondo, animazioni, servizio
├── scripts/                            kit di installazione e ottimizzazione per Windows
├── release/GlassTV.apk                 build pronta da installare
├── docs/                               architettura, schermate, banner
├── CHANGELOG.md                        tutte le versioni
└── ROADMAP.md                          prossimi sviluppi
```

## 🛣️ Evoluzione

Il progetto è nato sul DAZN TV Box ed è cresciuto versione dopo versione fino al porting sullo Xiaomi: ottimizzazione del box → primo launcher → browser → centro di controllo → impostazioni in vetro → home personalizzabile → motore glass più veloce → orologio personalizzabile → Xiaomi con 4K e Dolby Vision → indicatore volume liquid glass.
Tutti i dettagli sono in **[CHANGELOG.md](CHANGELOG.md)** e i prossimi passi in **[ROADMAP.md](ROADMAP.md)**: timer di spegnimento, salvaschermo lockscreen, riordino delle app, meteo, temi e 4K 60 Hz automatico. Continuerò a migliorarlo nel tempo.

## 👤 Autore

<table>
<tr>
<td>

**Alen Henjas**
Studente di Ingegneria Informatica · UNIMORE

Ho ideato, progettato e sviluppato Glass TV: analisi del dispositivo, interfaccia, motore grafico, servizio di sistema, ottimizzazioni e documentazione.

[github.com/alenhenjas](https://github.com/alenhenjas)

</td>
</tr>
</table>

Progetto gemello: **[Glass TV · DAZN TV Box](https://github.com/alenhenjas/glass-tv-dazn)**

## 📄 Licenza

Rilasciato con licenza [MIT](LICENSE). Componenti di terze parti in [NOTICE.md](NOTICE.md).
Progetto indipendente, non affiliato a Xiaomi, Google o Apple.

<div align="center"><sub>Glass TV · © 2026 Alen Henjas</sub></div>
