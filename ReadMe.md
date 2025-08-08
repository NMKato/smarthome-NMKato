//
//  ReadMe.md
//  SmartHome
//
//  Created by Nikolas Kato on 25.07.25
//

🏠 SmartHome iOS App
Ein modernes Smart Home Control System für iOS, entwickelt mit SwiftUI und Swift. Diese App ermöglicht die zentrale Steuerung verschiedener IoT-Geräte in einem intelligenten Zuhause.
Bild anzeigen
Bild anzeigen
Bild anzeigen
Bild anzeigen
📱 Screenshots & Demo

Hinweis: Screenshots und Demo-Videos werden in Kürze hinzugefügt

🎯 Über das Projekt
Dies ist mein zweites Wochenprojekt im Rahmen meiner Weiterbildung zum iOS App-Entwickler. Das Projekt demonstriert moderne iOS-Entwicklungspraktiken und innovative UI/UX-Konzepte für Smart Home Anwendungen.
Entwicklungszeit: 2 Wochen
Status: In aktiver Entwicklung 🚧
Ziel: Kontinuierliche Weiterentwicklung mit neuen Features
✨ Features
🏡 Hauptfunktionen

Geräte-Management: Hinzufügen, Bearbeiten und Löschen von Smart Home Geräten
Raumbasierte Organisation: Intelligente Gruppierung nach Räumen und Gerätetypen
Zentrale Steuerung: Bulk-Toggle für alle Geräte eines Typs pro Raum
Detailsteuerung: Spezifische Einstellungen je Gerätetyp

🎛️ Unterstützte Gerätetypen

💡 Licht: Farbtemperatur-Kontrolle (2000K - 6000K)
🔥 Heizung: Temperatur-Regelung (6°C - 35°C)
🔒 Türschloss: Auf-/Zuschließen mit Status-Anzeige
🚗 Garage: Öffnen/Schließen mit visueller Bestätigung

🎨 UI/UX Features

Native iOS TabBar: Nahtlose Navigation zwischen Home und Räume
Swipe-to-Delete: Intuitive Geräteverwaltung mit iOS-konformen Gesten
Swipe-to-Edit: Schnelle Bearbeitung von Geräte-Eigenschaften
Collapsible Header: Platzsparende UI mit Floating-Action-Button
Context Menu: Moderne Long-Press Interaktionen
Smooth Animations: Flüssige Übergänge und State-Änderungen

🏗️ Technische Highlights

MVVM Architektur: Saubere Trennung von UI und Business Logic
State Synchronisation: Echtzeit-Updates zwischen verschiedenen Views
Custom Components: Wiederverwendbare UI-Komponenten
Dynamic Grouping: Intelligente Kategorisierung von Geräten
Form Validation: Robuste Eingabevalidierung mit User Feedback

🛠️ Technologie-Stack
Frameworks & APIs

SwiftUI 6.0 - Declarative UI Framework
Swift 5.9 - Programmiersprache
Foundation - Core Framework
UIKit (Interop) - Native iOS Components

Architektur & Patterns

MVVM (Model-View-ViewModel) - Architekturmuster
ObservableObject - State Management
@Binding & @State - Reactive Data Flow
Coordinator Pattern - Navigation Management

Design & Styling

SF Symbols - Native iOS Iconographie
Custom Images - Gerätespezifische Grafiken
Native iOS Styling - TabBar, Navigation, Alerts
Custom Color Palette - Brand-konsistente Farbgebung

📁 Projektstruktur
SmartHome/
├── Models/
│   ├── Devices.swift                 # Core Data Model
│   └── RoomGroupingHelper.swift      # Grouping Logic
├── ViewModels/
│   ├── RoomViewModel.swift           # Room Logic
│   └── HeaderViewModel.swift         # Form Management
├── Views/
│   ├── MainPageView.swift           # Home Screen
│   ├── RoomsView.swift              # Room Overview
│   ├── RoomView.swift               # Device Detail Control
│   ├── MenuView.swift               # Tab Navigation
│   └── Components/
│       ├── BoxViewDevice.swift      # Device List Item
│       ├── RoomDeviceBox.swift      # Device Detail Card
│       ├── MultiRoomBox.swift       # Room Group Control
│       └── HeaderSmartHomeView.swift # Add Device Form
├── Supporting Files/
│   ├── SmartHomeApp.swift           # App Entry Point
│   └── Assets.xcassets/             # Images & Colors
└── README.md
🚀 Installation & Setup
Voraussetzungen

Xcode 15.0+
iOS 17.0+ Simulator oder Device
macOS Sonoma 14.0+

Installation

Repository klonen:
bashgit clone https://github.com/NMKato/SmartHome-iOS.git
cd SmartHome-iOS

Xcode öffnen:
bashopen SmartHome.xcodeproj

Build & Run:

Target auswählen (iOS Simulator oder Device)
Cmd + R drücken oder ▶️ Play Button



Erste Schritte

Gerät hinzufügen: Nutze die Header-Sektion zum Hinzufügen neuer Geräte
Räume erkunden: Wechsle zum "Räume" Tab für organisierte Ansicht
Geräte steuern: Tippe auf Geräte für Detailsteuerung
Bulk Control: Nutze Room-Toggles für Gruppensteuerung

🔧 Development Roadmap
🎯 Geplante Features (v2.0)

 Persistent Storage - Core Data Integration
 Real IoT Integration - HomeKit/Matter Support
 User Authentication - Sichere Anmeldung
 Cloud Sync - Multi-Device Synchronisation
 Automation Rules - Time-based & Trigger-based
 Energy Monitoring - Verbrauchsanalyse
 Voice Control - Siri Shortcuts Integration
 Widgets - Home Screen Widgets
 Dark Mode - Vollständige Dark Mode Unterstützung
 Accessibility - VoiceOver & Dynamic Type

🐛 Bekannte Issues

 Animation-Performance bei vielen Geräten optimieren
 State-Persistence zwischen App-Neustarts
 Memory-Optimierung für große Gerätezahlen

🤝 Contributing & Feedback
Da ich noch in der Lernphase bin, sind Kommentare, Anmerkungen und Verbesserungsvorschläge sehr willkommen!
Wie du helfen kannst:

🐛 Issues melden: Bugs oder Verbesserungsideen
💡 Feature Requests: Neue Funktionsideen
📝 Code Reviews: Feedback zu Code-Qualität und Architektur
🎨 Design Feedback: UI/UX Verbesserungsvorschläge
📚 Learning Resources: Empfehlungen für iOS Development

Feedback-Bereiche:

Code Architecture: Ist die MVVM-Implementierung korrekt?
SwiftUI Best Practices: Wo kann ich moderne SwiftUI-Patterns besser nutzen?
Performance: Optimierungsmöglichkeiten?
iOS Guidelines: Entspricht die App den Human Interface Guidelines?

📚 Lessons Learned
Was ich gelernt habe:

State Management in SwiftUI mit @Binding und @State
MVVM Architektur für saubere Code-Organisation
Custom Components und deren Wiederverwendbarkeit
Navigation Patterns mit TabView und NavigationStack
Form Validation und User Input Handling
Animation & Transitions für bessere UX

Herausforderungen:

State Synchronisation zwischen verschiedenen Views
Index-out-of-range Bugs bei dynamischen Listen
UI Layout für verschiedene Screen-Größen
Memory Management bei komplexen Bindings


Apple Developer Documentation - SwiftUI Guidelines
iOS Development Community - Stack Overflow, Reddit, Discord
Design Inspiration - Apple's Home App, Philips Hue App
Weiterbildungsinstitut - Mentoring und Feedback

📞 Kontakt

GitHub: @NMKato
Email: [nmkato@web.de]



⭐ Wenn dir das Projekt gefällt, gib gerne einen Star! Es motiviert mich sehr in meinem Lernprozess!

Hinweis: Dieses Projekt ist Teil meiner iOS App-Entwickler Weiterbildung und dient primär Lernzwecken. Kommerzielle Nutzung nach Absprache.

