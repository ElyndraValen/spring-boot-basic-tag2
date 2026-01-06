# 🚀 Spring Boot Basic - Tag 2

**Der Spring Container & Dependency Injection**

Von Elyndra Valen, Senior Entwicklerin bei Java Fleet Systems Consulting

---

## 📋 Übersicht

Dieses Projekt enthält alle Code-Beispiele aus dem Blogbeitrag **"Tag 2: Der Spring Container & Dependency Injection"** von [java-developer.online](https://www.java-developer.online/tag-2-der-spring-container/).

Du lernst:
- ✅ Den Spring Container verstehen (ApplicationContext)
- ✅ @Component, @Service, @Controller Annotations
- ✅ Service-Layer erstellen und einbinden
- ✅ Dependency Injection – alle drei Varianten
- ✅ Constructor Injection implementieren (Best Practice!)
- ✅ Lombok @RequiredArgsConstructor für cleanen Code
- ✅ Spring Container debuggen (Beans auslesen)
- ✅ Bean Lifecycle (@PostConstruct, @PreDestroy)

---

## 🎯 Projektstruktur

```
spring-boot-basic-tag2/
├── pom.xml                                    # Maven Dependencies
├── README.md                                  # Diese Datei
├── index.html                                 # Projekt-Startseite (Dark/Orange/White Design)
└── src/main/
    ├── java/com/javafleet/springbootbasic/
    │   ├── SpringBootBasicTag2Application.java    # Main Class
    │   ├── config/
    │   │   └── AppConfig.java                     # Custom Bean Konfiguration
    │   ├── controller/
    │   │   ├── HelloController.java               # Welcome Endpoint
    │   │   ├── PersonController.java              # Person REST API
    │   │   └── ContextController.java             # Spring Container Debug
    │   ├── model/
    │   │   └── Person.java                        # Person Model
    │   └── service/
    │       ├── PersonServiceInterface.java        # Service Interface
    │       ├── DatabasePersonService.java         # Hauptimplementierung
    │       └── MockPersonService.java             # Alternative Implementation
    └── resources/
        └── application.properties                 # Spring Konfiguration
```

---

## 🚀 Schnellstart

### Voraussetzungen

- **Java 21+** (oder Java 17)
- **Maven 3.8+**
- **IDE**: NetBeans, IntelliJ IDEA, Eclipse oder VS Code
- **Optional**: curl oder Postman zum Testen

### Installation & Start

```bash
# 1. Projekt in deine IDE importieren
#    NetBeans: File → Open Project → spring-boot-basic-tag2
#    IntelliJ: Open → spring-boot-basic-tag2/pom.xml

# 2. Dependencies downloaden (falls nicht automatisch)
mvn clean install

# 3. Application starten
mvn spring-boot:run

# Oder direkt aus der IDE: Run → SpringBootBasicTag2Application
```

**Erwartete Console-Ausgabe beim Start:**

```
╔════════════════════════════════════════════════════════════╗
║                                                            ║
║        🚀 Spring Boot Basic - Tag 2                       ║
║        Der Spring Container & Dependency Injection        ║
║                                                            ║
║        📚 Java Fleet Systems Consulting                   ║
║        👩‍💻 Von Elyndra Valen                                ║
║                                                            ║
╚════════════════════════════════════════════════════════════╝

🔧 Spring Container wird gestartet...
📦 Beans werden erstellt und injiziert...

🎲 Faker Bean wird erstellt (Locale: de)
🔧 1️⃣ DatabasePersonService Konstruktor wird aufgerufen
🧪 MockPersonService wird erstellt (wird nicht aktiv genutzt)
🚀 2️⃣ @PostConstruct - Service ist bereit!
📊 3️⃣ Generiere 100 Testpersonen mit DataFaker...
✅ 100 Personen erfolgreich generiert!
💡 Beispiel: Max Mustermann - max.mustermann@example.com

Started SpringBootBasicTag2Application in 2.345 seconds
```

Die App läuft jetzt auf: **http://localhost:8080**

---

## 🧪 Endpoints testen

### 1. Welcome Endpoint

```bash
curl http://localhost:8080/

# Response:
{
  "message": "🚀 Willkommen bei Spring Boot Basic - Tag 2",
  "course": "Der Spring Container & Dependency Injection",
  "author": "Elyndra Valen - Java Fleet Systems Consulting",
  ...
}
```

### 2. Alle Personen abrufen

```bash
curl http://localhost:8080/api/persons

# Response: 100 Personen mit realistischen Daten
[
  {
    "id": 1,
    "firstName": "Max",
    "lastName": "Mustermann",
    "email": "max.mustermann@example.com"
  },
  ...
]
```

### 3. Eine Person abrufen

```bash
curl http://localhost:8080/api/persons/1

# Response:
{
  "id": 1,
  "firstName": "Max",
  "lastName": "Mustermann",
  "email": "max.mustermann@example.com"
}
```

### 4. Neue Person erstellen

```bash
curl -X POST http://localhost:8080/api/persons \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Erika",
    "lastName": "Mustermann",
    "email": "erika@test.de"
  }'

# Response:
{
  "id": 101,
  "firstName": "Erika",
  "lastName": "Mustermann",
  "email": "erika@test.de"
}
```

### 5. Spring Container debuggen

```bash
# Nur eigene Beans anzeigen
curl http://localhost:8080/api/context/my-beans

# Response:
[
  "contextController",
  "databaseService",
  "helloController",
  "mockService",
  "personController"
]

# Anzahl aller Beans
curl http://localhost:8080/api/context/bean-count

# Response:
{
  "totalBeans": 137,
  "message": "Spring Boot Auto-Configuration hat 137 Beans für dich erstellt!"
}

# Details zu einer Bean
curl http://localhost:8080/api/context/bean-info/databaseService

# Response:
{
  "beanName": "databaseService",
  "beanClass": "com.javafleet.springbootbasic.service.DatabasePersonService",
  "isSingleton": true,
  "isPrototype": false,
  "exists": true
}
```

---

## 💡 Wichtige Konzepte

### 1. Spring Container (ApplicationContext)

Der Spring Container ist wie ein Restaurant-Manager:
- Erstellt alle Objekte (Beans)
- Verwaltet deren Lebenszyklus
- Verbindet sie miteinander (Dependency Injection)
- Räumt auf wenn's vorbei ist

### 2. Annotations

| Annotation | Zweck |
|-----------|-------|
| `@Component` | Allgemeine Spring-Komponente |
| `@Service` | Business-Logik (empfohlen für Services) |
| `@Controller` | MVC Controller (gibt HTML zurück) |
| `@RestController` | REST API Controller (gibt JSON zurück) |
| `@Configuration` | Konfigurationsklasse mit @Bean Methoden |

### 3. Dependency Injection - Die drei Wege

#### ❌ Field Injection (Nicht empfohlen!)

```java
@RestController
public class PersonController {
    @Autowired
    private PersonService personService; // Schlecht!
}
```

**Probleme:**
- Nicht testbar ohne Spring
- Kann nicht `final` sein
- Versteckte Dependencies

#### 🤷 Setter Injection (Manchmal okay)

```java
@RestController
public class PersonController {
    private PersonService personService;
    
    @Autowired
    public void setPersonService(PersonService personService) {
        this.personService = personService;
    }
}
```

**Probleme:**
- Kann nicht `final` sein
- Optionale Dependency (kann null sein)

#### ✅ Constructor Injection (EMPFOHLEN!)

```java
@RestController
@RequiredArgsConstructor // Lombok generiert Konstruktor!
public class PersonController {
    private final PersonService personService; // final = immutable!
    
    // Konstruktor wird von Lombok generiert
    // Spring nutzt ihn für Dependency Injection
}
```

**Vorteile:**
- ✅ `final` möglich (immutable, Thread-safe)
- ✅ Einfach testbar
- ✅ Klare Dependencies
- ✅ Spring Best Practice!

### 4. Bean Lifecycle

```java
@Service
public class DatabasePersonService {
    
    // 1. Konstruktor wird aufgerufen
    public DatabasePersonService(Faker faker) {
        System.out.println("1️⃣ Konstruktor");
    }
    
    // 2. Dependencies werden injiziert (automatisch)
    
    // 3. @PostConstruct wird ausgeführt
    @PostConstruct
    public void init() {
        System.out.println("2️⃣ @PostConstruct - Bean ist bereit!");
        // Initialisierung hier
    }
    
    // 4. Bean ist bereit für Nutzung
    
    // 5. Beim Shutdown: @PreDestroy
    @PreDestroy
    public void cleanup() {
        System.out.println("🔴 @PreDestroy - Aufräumen!");
    }
}
```

---

## 🎓 Lernziele erreicht?

- [ ] **Grundlagen:**
  - [ ] PersonService erstellt mit `@Service`
  - [ ] PersonController nutzt Service via Constructor Injection
  - [ ] `final` beim Service Field verwendet
  - [ ] GET /api/persons funktioniert
  - [ ] Unterschied Field/Setter/Constructor Injection verstanden

- [ ] **Professional:**
  - [ ] Lombok Dependency hinzugefügt
  - [ ] `@RequiredArgsConstructor` verwendet
  - [ ] ContextController erstellt
  - [ ] Bean Lifecycle mit `@PostConstruct`/`@PreDestroy` getestet

- [ ] **Bonus:**
  - [ ] Interface `PersonServiceInterface` erstellt
  - [ ] Zwei Service-Implementierungen (Database + Mock)
  - [ ] `@Primary` oder `@Qualifier` verstanden

---

## 🔥 Troubleshooting

### Problem: PersonService nicht gefunden

**Fehler:**
```
Parameter 0 of constructor in PersonController required a bean of type 'PersonService' that could not be found.
```

**Lösung:**
- Prüfe ob `@Service` Annotation vorhanden ist
- Service muss im gleichen Package oder Sub-Package wie die Main-Class sein

### Problem: Lombok funktioniert nicht

**Fehler:**
```
cannot find symbol: class RequiredArgsConstructor
```

**Lösung:**
```bash
# Clean and Build
mvn clean install

# In NetBeans: Rechtsklick auf Projekt → Clean and Build
```

### Problem: Mehrere Beans vom gleichen Typ

**Fehler:**
```
expected single matching bean but found 2: databaseService, mockService
```

**Lösung:**
- Füge `@Primary` zur bevorzugten Implementation hinzu
- ODER nutze `@Qualifier("databaseService")` im Controller

---

## 📚 Weiterführende Ressourcen

### Offizielle Dokumentation

- [Spring Framework - Dependency Injection](https://docs.spring.io/spring-framework/reference/core/beans/dependencies/factory-collaborators.html)
- [Spring Boot Reference Guide](https://docs.spring.io/spring-boot/docs/current/reference/html/)
- [Project Lombok](https://projectlombok.org/)

### Java Fleet Blogbeiträge

- **Tag 1:** [Spring Boot Einführung & REST API](https://www.java-developer.online/tag-1-spring-boot-einfuehrung/)
- **Tag 2:** [Spring Container & DI](https://www.java-developer.online/tag-2-der-spring-container/) ← Du bist hier!
- **Tag 3:** [Thymeleaf & HTML Views](https://www.java-developer.online/tag-3-von-json-zu-html-thymeleaf/)

---

## 🤝 Feedback & Fragen

Du hast Fragen oder Feedback? Schreib mir!

📧 **Email:** elyndra.valen@java-developer.online  
🌐 **Website:** [https://www.java-developer.online](https://www.java-developer.online)  
💻 **GitHub:** [https://github.com/ElyndraValen](https://github.com/ElyndraValen)

---

## 📅 Nächster Schritt: Tag 3

**Thymeleaf & HTML – Webseiten statt JSON**

Was du lernen wirst:
- Unterschied `@RestController` vs. `@Controller`
- Thymeleaf Template Engine
- Model & View Konzept
- Erste HTML-Seite mit dynamischen Daten
- `th:text`, `th:each`, `th:href` nutzen

👉 [Zum Blogbeitrag Tag 3](https://www.java-developer.online/tag-3-von-json-zu-html-thymeleaf/)

---

## 🖖 Live long and prosper

**Keep coding, keep learning!**

Von Elyndra Valen  
Java Fleet Systems Consulting

---

*Letzte Aktualisierung: November 2025*  
*Version: 1.0.0*
