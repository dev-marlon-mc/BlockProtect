# BlockProtect-Testserver

1. Führe im Projektordner `.\gradlew.bat clean build` mit JDK 25 aus. Gradle kopiert das Plugin nach `test-server/plugins/BlockProtect.jar`.
2. Lade [Paper 26.3 Build 273](https://fill-data.papermc.io/v1/objects/2279e4e07120679c8847eee24565b37494b8189b7fd9f33767a3757f2f041364/paper-26.3-273.jar) herunter und lege `paper-26.3-273.jar` in diesem Ordner ab.
3. Lies die [Minecraft-EULA](https://aka.ms/MinecraftEULA) und setze nach Zustimmung `eula=true` in `eula.txt`.
4. Starte `start-test-server.ps1` mit Java 25.
5. Gib in der Serverkonsole `op <deinSpielername>` ein und verbinde dich lokal mit `localhost:25565`.

Für gemeinsame Tests mit AzubiCore kopierst du dessen für Paper 26.3 gebautes JAR nach `plugins/`.

Nützliche Befehle im Spiel:

- `/bp inspect` – Klick auf einen Block zeigt seine Audit-Historie.
- `/bp gui` – einfaches Menü für die wichtigsten Admin-Funktionen.
- `/bp lookup` – räumliche Suche mit Standardwerten.
- `/bp lookup gui` – räumliche Suche als übersichtliche Inventar-GUI.
- `/bp lookup help` – verständliche Filterhilfe mit Beispielen.
- `/bp lookup --radius 20 --player Steve --action break --since 2h` – lesbare Filter in beliebiger Reihenfolge.
- `/bp lookup filter` – klickbare Filterauswahl nach einer Suche.
- `/bp lookup block --action break` – den Block unter dem Fadenkreuz prüfen.
- `/bp status` – Tracking, Module und Queue.
- `/bp config list` – alle live änderbaren Einstellungen.
- `/bp config set tracking.modules.chat true` – Änderung sofort aktiv, ohne Reload.
- `/bp module set blocks off` – Modul sofort deaktivieren.

Der Testserver ist absichtlich auf `online-mode=false` und `spawn-protection=0` für lokale Tests eingestellt. Nicht öffentlich erreichbar machen.
