# 🚀 Quick Start Guide

**Spring Boot Basic Tag 2 - In 5 Minuten loslegen!**

---

## ⚡ Schnellstart (Linux/Mac)

```bash
# 1. Projekt entpacken
cd spring-boot-basic-tag2-master   # bei git clone: spring-boot-basic-tag2

# 2. Starten (automatisch alle Dependencies installieren)
./START.sh

# 3. In neuem Terminal: Tests ausführen
./CURL_TESTS.sh
```

## 🪟 Schnellstart (Windows)

```cmd
# 1. Projekt entpacken
cd spring-boot-basic-tag2-master   # bei git clone: spring-boot-basic-tag2

# 2. Starten
mvn clean install
mvn spring-boot:run

# 3. Browser öffnen
start http://localhost:8080/
```

## 🎯 Die wichtigsten Endpoints

| Endpoint | Beschreibung |
|----------|--------------|
| http://localhost:8080/ | Projekt-Übersicht |
| http://localhost:8080/api/persons | Alle 100 Testpersonen |
| http://localhost:8080/api/persons/1 | Eine Person (ID=1) |
| http://localhost:8080/api/context/my-beans | Deine Beans anzeigen |
| http://localhost:8080/api/context/bean-count | Wie viele Beans? |

## 🧪 Quick Tests

```bash
# Alle Personen
curl http://localhost:8080/api/persons

# Eine Person
curl http://localhost:8080/api/persons/1

# Neue Person erstellen
curl -X POST http://localhost:8080/api/persons \
  -H "Content-Type: application/json" \
  -d '{"firstName":"Max","lastName":"Mustermann","email":"max@test.de"}'

# Eigene Beans anzeigen
curl http://localhost:8080/api/context/my-beans

# Anzahl aller Beans
curl http://localhost:8080/api/context/bean-count
```

## 📁 In IDE öffnen

### NetBeans
1. File → Open Project
2. Ordner `spring-boot-basic-tag2` auswählen
3. Run → Run Project

### IntelliJ IDEA
1. Open → `spring-boot-basic-tag2/pom.xml`
2. Open as Project
3. Run → SpringBootBasicTag2Application

### Eclipse
1. File → Import → Maven → Existing Maven Projects
2. Root Directory: `spring-boot-basic-tag2`
3. Run As → Spring Boot App

### VS Code
1. Open Folder → `spring-boot-basic-tag2`
2. Install: Extension Pack for Java, Spring Boot Extension Pack
3. Run → Start Debugging

## 🔧 Troubleshooting

### Port 8080 belegt?
```bash
# Port ändern in application.properties:
server.port=8081
```

### Maven Fehler?
```bash
mvn clean install -U
```

### Lombok Fehler?
```bash
# NetBeans: Clean and Build
# IntelliJ: Enable Annotation Processing
#   Settings → Build → Compiler → Annotation Processors → Enable
```

## 📖 Vollständige Dokumentation

Siehe **README.md** für ausführliche Erklärungen!

---

**Live long and prosper! 🖖**

Von Elyndra Valen • Java Fleet Systems
