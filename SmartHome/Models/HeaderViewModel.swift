//
//  HeaderViewModel.swift
//  SmartHome
//
//  Created by Nikolas Kato on 24.07.25.
//

import Foundation
import SwiftUI



class HeaderViewModel: ObservableObject {
    @Published var deviceName: String = ""
    @Published var deviceRoom: String = ""
    @Published var selectedType: String = "Licht"
    @Published var showValidationError: Bool = false
    @Published var errorMessage: String = ""
    
    let deviceTypes = ["Licht", "Heizung", "Türschloss", "Garage"]
    
    func validateAndAddDevice() -> Devices? {
// Namen validieren
        let trimmedName = deviceName.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty else {
            showError("Gerätename darf nicht leer sein")
            return nil
        }
        
// Raum validieren
        let trimmedRoom = deviceRoom.trimmingCharacters(in: .whitespaces)
        guard !trimmedRoom.isEmpty else {
            showError("Raum darf nicht leer sein")
            return nil
        }
        
// Neues Gerät erstellen
        let newDevice = Devices(
            name: trimmedName,
            type: selectedType,
            room: trimmedRoom,
            isOn: false
        )
        
// Felder zurücksetzen nach erfolgreichem Hinzufügen
        resetFields()
        return newDevice
    }
    
    private func showError(_ message: String) {
        errorMessage = message
        showValidationError = true
        
// Error nach 3 Sekunden automatisch ausblenden
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.showValidationError = false
        }
    }
    
    private func resetFields() {
        deviceName = ""
        deviceRoom = ""
        showValidationError = false
        errorMessage = ""
    }
}
