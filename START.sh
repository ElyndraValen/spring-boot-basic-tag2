#!/bin/bash

# ============================================
# Spring Boot Basic Tag 2 - Start Script
# Java Fleet Systems Consulting
# ============================================

echo "╔════════════════════════════════════════════════════════════╗"
echo "║                                                            ║"
echo "║        🚀 Spring Boot Basic - Tag 2                       ║"
echo "║        Der Spring Container & Dependency Injection        ║"
echo "║                                                            ║"
echo "║        📚 Java Fleet Systems Consulting                   ║"
echo "║        👩‍💻 Von Elyndra Valen                                ║"
echo "║                                                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Check if Maven is installed
if ! command -v mvn &> /dev/null
then
    echo "❌ Maven ist nicht installiert!"
    echo "   Bitte installiere Maven: https://maven.apache.org/install.html"
    exit 1
fi

echo "✅ Maven gefunden: $(mvn -version | head -n 1)"
echo ""

# Check Java version
if ! command -v java &> /dev/null
then
    echo "❌ Java ist nicht installiert!"
    exit 1
fi

echo "✅ Java gefunden: $(java -version 2>&1 | head -n 1)"
echo ""

# Clean and install
echo "🧹 Clean & Install Dependencies..."
mvn clean install -DskipTests

if [ $? -ne 0 ]; then
    echo "❌ Maven Build fehlgeschlagen!"
    exit 1
fi

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ Dependencies installiert!                             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo "🚀 Starte Spring Boot Application..."
echo ""
echo "📍 Nach dem Start verfügbar unter:"
echo "   🏠 http://localhost:8080/"
echo "   👥 http://localhost:8080/api/persons"
echo "   🔍 http://localhost:8080/api/context/my-beans"
echo ""
echo "⏹️  Stoppen mit: Ctrl+C"
echo ""

# Start application
mvn spring-boot:run
