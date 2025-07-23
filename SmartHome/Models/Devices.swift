//
//  Devices.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import Foundation
import SwiftUICore

struct Devices: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let room: String
    var isOn: Bool
    
// Device spezifische Settings
    var lightTemperature: Double = 3000.0
    var heatingTemperature: Double = 20.0
    var lockState: Bool = false
    
// iconData
    var iconData:(icon: String, color: Color) {
        switch self.type {
        case "Licht":
            return ("lightbulb.fill", .yellow)
        case "Heizung":
            return ("thermometer", .red)
        case "Türschloss":
            return ("lock.fill", .gray)
        default:
            return ("house.fill", .gray)
        }
    }
    
//  Display Value Computed Property
    var displayValue: String {
        switch self.type {
        case "Licht":
            return "\(Int(lightTemperature))K"
        case "Heizung":
            return String(format: "%.1f°C", heatingTemperature)
        case "Türschloss":
            return lockState ? "🔓" : "🔒"
        case "Garage":
            return lockState ? "⬆️" : "⬇️"
        default:
            return "---"
        }
    }
    
// Display Description Computed Property
    var displayDescription: String {
        switch self.type {
        case "Licht":
            return "Farbtemperatur"
        case "Heizung":
            return "Zieltemperatur"
        case "Türschloss":
            return lockState ? "Aufgeschlossen" : "Verschlossen"
        case "Garage":
            return lockState ? "Geöffnet" : "Geschlossen"
        default:
            return "Status"
        }
    }
}

    
    
    
