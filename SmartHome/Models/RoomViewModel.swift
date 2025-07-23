//
//  RoomViewModel.swift
//  SmartHome
//
//  Created by Nikolas Kato on 23.07.25.
//

import Foundation
import SwiftUI




class RoomViewModel: ObservableObject {
    
// MARK: - published properties

    @Published var lightTemperature: Double = 3000.0
    @Published var heatingTemperature: Double = 20.0
    @Published var lockState: Bool = false
    
// MARK: - device logic functions
    
// findet Gerät über ID
    func findDevice(with id: UUID, in deviceList: [Devices]) -> Devices? {
        return deviceList.first { $0.id == id }
    }
    
// findet gerät für Übergabe
    func findDeviceIndex(with id: UUID, in deviceList: [Devices]) -> Int? {
        return deviceList.firstIndex { $0.id == id }
    }
    
// Update device State
    func updateDeviceState(deviceId: UUID, isOn: Bool, in deviceList: inout [Devices]) {
        if let index = findDeviceIndex(with: deviceId, in: deviceList) {
            deviceList[index].isOn = isOn
        }
    }
    
    // MARK: - Text & display logic

    
    func subtitleText(for deviceType: String) -> String {
        switch deviceType {
        case "Licht":
            return "Farbtemperatur Einstellung"
        case "Heizung":
            return "Temperatur Einstellung"
        case "Türschloss":
            return "Schloss Status"
        case "Garage":
            return "Garage Status"
        default:
            return "Gerät Steuerung"
        }
    }
    
    func displayValue(for deviceType: String) -> String {
        switch deviceType {
        case "Licht":
            return "\(Int(lightTemperature))K"
        case "Heizung":
            return String(format: "%.1f°C", heatingTemperature)
        case "Türschloss":
            return lockState ? "🔓" : "🔒"
        case "Garage":
            return lockState ? "⬆️" : "⬇️"
        default:
            return "N/A"
        }
    }
    
    func displayDescription(for deviceType: String) -> String {
        switch deviceType {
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
    
    func controlTitle(for deviceType: String) -> String {
        switch deviceType {
        case "Licht":
            return "Farbtemperatur einstellen:"
        case "Heizung":
            return "Temperatur einstellen:"
        case "Türschloss":
            return "Schloss Steuerung:"
        case "Garage":
            return "Garage Steuerung:"
        default:
            return "Keine Steuerung verfügbar"
        }
    }
    
    // MARK: - Helfer funktion
    
    func colorForTemperature(_ temperature: Double) -> Color {
        let normalizedTemp = (temperature - 2000) / (6000 - 2000)
        if normalizedTemp < 0.5 {
            return Color.orange.opacity(0.7 + normalizedTemp * 0.3)
        } else {
            return Color.blue.opacity(0.7 + (1 - normalizedTemp) * 0.3)
        }
    }
    
    // MARK: - Device control actions
    
    func setLockState(_ state: Bool, for deviceId: UUID, in deviceList: inout [Devices]) {
        lockState = state
        updateDeviceState(deviceId: deviceId, isOn: state, in: &deviceList)
    }
    
    func initializeLockState(from device: Devices) {
        lockState = device.isOn
    }
    
   
    
    func getRoomDetails(for device: Devices) -> String {
        return "Raum: \(device.room)"  // German UI text
    }
    
    func getDeviceIcon(for deviceType: String) -> String {
        switch deviceType {
        case "Licht":
            return "lightbulb.fill"
        case "Heizung":
            return "thermometer"
        case "Türschloss":
            return "lock.fill"
        case "Garage":
            return "car.garage"
        default:
            return "house.fill"
        }
    }
    
    func getDeviceColor(for deviceType: String) -> Color {
        switch deviceType {
        case "Licht":
            return .yellow
        case "Heizung":
            return .red
        case "Türschloss":
            return .gray
        case "Garage":
            return .blue
        default:
            return .gray
        }
    }
}
