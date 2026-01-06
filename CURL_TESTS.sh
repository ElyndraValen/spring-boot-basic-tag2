#!/bin/bash

# ============================================
# Spring Boot Basic Tag 2 - API Tests
# Java Fleet Systems Consulting
# ============================================

BASE_URL="http://localhost:8080"

echo "╔════════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║        🧪 API Tests - Spring Boot Basic Tag 2            ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Check if server is running
echo "🔍 Prüfe ob Server läuft..."
if ! curl -s "$BASE_URL/" > /dev/null 2>&1; then
    echo "❌ Server läuft nicht auf $BASE_URL"
    echo "   Bitte starte erst: ./START.sh"
    exit 1
fi
echo "✅ Server läuft!"
echo ""

# Function to print test header
print_test() {
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🧪 TEST: $1"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

# Test 1: Welcome Endpoint
print_test "GET / - Welcome Page"
echo "curl $BASE_URL/"
echo ""
curl -s "$BASE_URL/" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/"

# Test 2: Alle Personen (nur erste 3)
print_test "GET /api/persons - Alle Personen (erste 3)"
echo "curl $BASE_URL/api/persons | head -30"
echo ""
curl -s "$BASE_URL/api/persons" | python3 -m json.tool 2>/dev/null | head -30 || curl -s "$BASE_URL/api/persons" | head -30

# Test 3: Eine Person
print_test "GET /api/persons/1 - Eine Person"
echo "curl $BASE_URL/api/persons/1"
echo ""
curl -s "$BASE_URL/api/persons/1" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/api/persons/1"

# Test 4: Person Count
print_test "GET /api/persons/count - Anzahl Personen"
echo "curl $BASE_URL/api/persons/count"
echo ""
curl -s "$BASE_URL/api/persons/count"
echo ""

# Test 5: Neue Person erstellen
print_test "POST /api/persons - Neue Person erstellen"
echo 'curl -X POST $BASE_URL/api/persons \'
echo '  -H "Content-Type: application/json" \'
echo '  -d '"'"'{"firstName":"Max","lastName":"Mustermann","email":"max@test.de"}'"'"
echo ""
curl -s -X POST "$BASE_URL/api/persons" \
  -H "Content-Type: application/json" \
  -d '{"firstName":"Max","lastName":"Mustermann","email":"max@test.de"}' | \
  python3 -m json.tool 2>/dev/null || \
  curl -s -X POST "$BASE_URL/api/persons" \
    -H "Content-Type: application/json" \
    -d '{"firstName":"Max","lastName":"Mustermann","email":"max@test.de"}'

# Test 6: Eigene Beans
print_test "GET /api/context/my-beans - Eigene Beans"
echo "curl $BASE_URL/api/context/my-beans"
echo ""
curl -s "$BASE_URL/api/context/my-beans" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/api/context/my-beans"

# Test 7: Bean Count
print_test "GET /api/context/bean-count - Anzahl aller Beans"
echo "curl $BASE_URL/api/context/bean-count"
echo ""
curl -s "$BASE_URL/api/context/bean-count" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/api/context/bean-count"

# Test 8: Bean Info
print_test "GET /api/context/bean-info/databaseService - Bean Details"
echo "curl $BASE_URL/api/context/bean-info/databaseService"
echo ""
curl -s "$BASE_URL/api/context/bean-info/databaseService" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/api/context/bean-info/databaseService"

# Test 9: Service Implementations
print_test "GET /api/context/service-implementations - Service Implementierungen"
echo "curl $BASE_URL/api/context/service-implementations"
echo ""
curl -s "$BASE_URL/api/context/service-implementations" | python3 -m json.tool 2>/dev/null || curl -s "$BASE_URL/api/context/service-implementations"

# Summary
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ Alle Tests abgeschlossen!                             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "💡 Weitere Endpoints:"
echo "   curl $BASE_URL/api/context/beans                    # ALLE Beans (100+)"
echo "   curl $BASE_URL/api/persons/42                       # Person mit ID 42"
echo ""
echo "📖 Für mehr Infos siehe: README.md oder index.html"
echo ""
