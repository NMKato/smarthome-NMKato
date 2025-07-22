//
//  RoomDeviceBox.swift
//  SmartHome
//
//  Created by Nikolas Kato on 22.07.25.
//

import SwiftUI

struct RoomDeviceBox: View {
    
    let deviceName: String
    let deviceType: String
    let deviceIcon: String
    let deviceColor: Color
    @State var isOn: Bool
    let isSelected: Bool
    
    
    
var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            HStack {
                // Icon mit Status-Ring
                ZStack {
                    Circle()
                        .fill(isOn ? deviceColor.opacity(0.15) : Color.gray.opacity(0.1))
                        .frame(width: 50, height: 50)
                    
                    if isOn {
                        Circle()
                            .stroke(deviceColor.opacity(0.3), lineWidth: 2)
                            .frame(width: 54, height: 54)
                    }
                    
                    Image(systemName: deviceIcon)
                        .font(.title2)
                        .foregroundColor(isOn ? deviceColor : .gray)
                }
                
                // Device Info
                VStack(alignment: .leading, spacing: 4) {
                    Text(deviceName)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text(deviceType)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    // Status Badge
                    HStack(spacing: 4) {
                        Circle()
                            .fill(isOn ? .green : .red)
                            .frame(width: 6, height: 6)
                        
                        Text(isOn ? "Aktiv" : "Inaktiv")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(isOn ? .green : .red)
                    }
                }
                
                Spacer()
                
                // Toggle
                Toggle("", isOn: $isOn)
                    .toggleStyle(SwitchToggleStyle(tint: deviceColor))
                    .scaleEffect(0.9)
            }
            
            if isSelected {
                            VStack(alignment: .leading, spacing: 12) {
                                Divider()
                                    .background(deviceColor.opacity(0.5))
                                
                                Text("📱 Ausgewähltes Gerät")
                                    .font(.headline)
                                    .foregroundColor(deviceColor)
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    detailRow(icon: "tag", title: "Name", value: deviceName)
                                    detailRow(icon: "cube", title: "Typ", value: deviceType)
                                    detailRow(icon: "power", title: "Status", value: isOn ? "Aktiv" : "Inaktiv")
                                }
                            }
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }
            
            
        }
        .padding(20)
        .frame(width: 380, height: isSelected ? 350 : 240)
        .background(Color.white)
        .cornerRadius(50)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 50)
                .stroke(
                    isSelected ? deviceColor : (isOn ? deviceColor : Color.gray.opacity(0.3)),
                    lineWidth: isSelected ? 4 : (isOn ? 2 : 1)
                )
        )
        .scaleEffect(
            isSelected ? 1.05 : (isOn ? 1.02 : 1.0)
        )
        .animation(.easeInOut(duration: 0.3), value: isSelected)
        .animation(.easeInOut(duration: 0.2), value: isOn)
    }
    private func detailRow(icon: String, title: String, value: String) -> some View {
        HStack {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(deviceColor)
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
    RoomDeviceBox(deviceName: "wohnzimmer", deviceType: "Licht", deviceIcon: "Licht", deviceColor: .yellow, isOn: true,isSelected: true)
}
