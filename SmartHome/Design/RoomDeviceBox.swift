//
//  RoomDeviceBox.swift
//  SmartHome
//
//  Created by Nikolas Kato on 22.07.25.
//

import SwiftUI

struct RoomDeviceBox: View {
    
    @Binding var device: Devices
    let isSelected: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
// Header mit Icon und Toggle
            
            HStack {
                
// Icon mit Status Ring
                ZStack {
                    Circle()
                        .fill(device.isOn ? device.iconData.color.opacity(0.2) : Color.gray.opacity(0.15))
                        .frame(width: 50, height: 50)
                    
                    if device.isOn {
                        Circle()
                            .stroke(device.iconData.color, lineWidth: 2)
                            .frame(width: 54, height: 54)
                    }
                    
                    Image(systemName: device.iconData.icon)
                        .font(.title2)
                        .foregroundColor(device.isOn ? device.iconData.color : .gray)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(device.name)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Text(device.type)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
// Toggle Switch
                Toggle("", isOn: $device.isOn)
                    .toggleStyle(SwitchToggleStyle(tint: device.iconData.color))
                    .scaleEffect(0.9)
            }
            
// MODERNE DISPLAY SECTION
            VStack(spacing: 8) {
// Schwarze Display Box mit dynamischem Wert
                Text(getDisplayValue(for: device))
                    .font(.system(size: 28, weight: .light))
                    .frame(width: 280, height: 60)
                    .background(Color.black)
                    .clipShape(
                        .rect(
                            topLeadingRadius: 20,
                            bottomLeadingRadius: 5,
                            bottomTrailingRadius: 20,
                            topTrailingRadius: 5
                        )
                    )
                    .foregroundColor(.blue)
                
                Text(getDisplayDescription(for: device))
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.vertical, 8)
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.blue.opacity(0.3), lineWidth: 1.0)
            )
            
// Details section Nur wenn ausgewählt
            if isSelected {
                VStack(alignment: .leading, spacing: 12) {
                    Divider()
                        .background(device.iconData.color)
                    
// Device Details
                    VStack(alignment: .leading, spacing: 10) {
                        detailRow(icon: "tag", title: "Name", value: device.name)
                        detailRow(icon: "cube", title: "Typ", value: device.type)
                        detailRow(icon: "location", title: "Raum", value: device.room)
                        
    // Status Row
                        HStack {
                            Image(systemName: "power")
                                .font(.caption)
                                .foregroundColor(.gray)
                                .frame(width: 20)
                            
                            Text("Status:")
                                .font(.caption)
                                .foregroundColor(.gray)
                            
 // Status Badge
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(device.isOn ? .green : .red)
                                    .frame(width: 6, height: 6)
                                
                                Text(device.isOn ? "Aktiv" : "Inaktiv")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(device.isOn ? .green : .red)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 0)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(device.isOn ? .green.opacity(0.15) : .red.opacity(0.15))
                            )
                            
                            Spacer()
                        }
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(20)
        .frame(width: 350, height: isSelected ? 300 : 220)
        .background(
            
// SCHWARZER HINTERGRUND FÜR DIE GANZE BOX
            
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.black)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    isSelected ? device.iconData.color : (device.isOn ? device.iconData.color.opacity(0.6) : Color.gray.opacity(0.3)),
                    lineWidth: isSelected ? 3 : (device.isOn ? 2 : 1)
                )
        )
        .shadow(color: device.isOn ? device.iconData.color.opacity(0.3) : .black.opacity(0.2), radius: 12, x: 0, y: 6)
        .scaleEffect(
            isSelected ? 1.05 : (device.isOn ? 1.02 : 1.0)
        )
        .animation(.easeInOut(duration: 0.3), value: isSelected)
        .animation(.easeInOut(duration: 0.2), value: device.isOn)
    }
    
    // MARK: - Display Logic Functions
    
    private func getDisplayValue(for device: Devices) -> String {
        switch device.type {
        case "Licht":
            return "3000K"  // Default Farbtemperatur
        case "Heizung":
            return "20.5°C"  // Default Temperatur
        case "Türschloss":
            return device.isOn ? "🔓" : "🔒"
        case "Garage":
            return device.isOn ? "⬆️" : "⬇️"
        default:
            return "---"
        }
    }
    
    private func getDisplayDescription(for device: Devices) -> String {
        switch device.type {
        case "Licht":
            return "Farbtemperatur"
        case "Heizung":
            return "Zieltemperatur"
        case "Türschloss":
            return device.isOn ? "Aufgeschlossen" : "Verschlossen"
        case "Garage":
            return device.isOn ? "Geöffnet" : "Geschlossen"
        default:
            return "Status"
        }
    }
    
    private func detailRow(icon: String, title: String, value: String) -> some View {
        HStack {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(.gray)
                .frame(width: 20)
            
            Text("\(title):")
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
            
            Spacer()
        }
    }
}

#Preview {
    VStack(spacing: 20) {

        RoomDeviceBox(
            device: .constant(Devices(name: "Tischlampe", type: "Licht", room: "Wohnzimmer", isOn: true)),
            isSelected: true
        )
    }
    .padding()
    .background(
        LinearGradient(colors: [.gray.opacity(0.3), .gray.opacity(0.1)], startPoint: .top, endPoint: .bottom)
    )
}
