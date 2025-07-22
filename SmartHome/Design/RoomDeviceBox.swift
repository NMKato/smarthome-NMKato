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
                
                HStack {
                    // Icon mit Status Ring
                    ZStack {
                        Circle()
                            .fill(device.isOn ? device.iconData.color.opacity(0.15) : Color.gray.opacity(0.1))
                            .frame(width: 50, height: 50)
                        
                        if device.isOn {
                            Circle()
                                .stroke(device.iconData.color.opacity(0.3), lineWidth: 2)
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
                            .foregroundColor(.primary)
                            .lineLimit(1)  // Sicherheitshalber falls der text zu lang wird
                        
                        Text(device.type)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                }
                
                HStack {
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
                    
                    Spacer()
                    
                    Toggle("", isOn: $device.isOn)
                        .toggleStyle(SwitchToggleStyle(tint: device.iconData.color))
                        .scaleEffect(0.9)
                }

                if isSelected {
                    VStack(alignment: .leading, spacing: 12) {
                        Divider()
                            .background(device.iconData.color.opacity(0.5))
                        
                        Text("Ausgewähltes Gerät")
                            .font(.headline)
                            .foregroundColor(device.iconData.color)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            detailRow(icon: "tag", title: "Name", value: device.name)
                            detailRow(icon: "cube", title: "Typ", value: device.type)
                            detailRow(icon: "power", title: "Status", value: device.isOn ? "Aktiv" : "Inaktiv")
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
            .padding(20)
            .frame(width: 350, height: 240)
            .background(Color.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected ? device.iconData.color : (device.isOn ? device.iconData.color : Color.gray.opacity(0.3)),
                        lineWidth: isSelected ? 4 : (device.isOn ? 2 : 1)
                    )
            )
            .scaleEffect(
                isSelected ? 1.05 : (device.isOn ? 1.02 : 1.0)
            )
            .animation(.easeInOut(duration: 0.3), value: isSelected)
            .animation(.easeInOut(duration: 0.2), value: device.isOn)
        }
        
        private func detailRow(icon: String, title: String, value: String) -> some View {
            HStack {
                Image(systemName: icon)
                    .font(.caption)
                    .foregroundColor(device.iconData.color)
                    .frame(width: 20)
                
                Text("\(title):")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
                
                Spacer()
            }
        }
    }


#Preview {
    RoomDeviceBox(
            device: .constant(Devices(name: "Wohnzimmer Lampe", type: "Licht", room: "Wohnzimmer", isOn: true)),
            isSelected: true
        )
    }
