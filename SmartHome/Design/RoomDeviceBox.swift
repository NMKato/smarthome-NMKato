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
                    RoundedRectangle(cornerRadius: 15)
                        .fill(device.isOn ? device.iconData.color.opacity(0.2) : Color.gray.opacity(0.15))
                        .frame(width: 50, height: 50)
                    
                    if device.isOn {
                        RoundedRectangle(cornerRadius: 15)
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
//  device.displayValue verwenden
                Text(device.displayValue)
                    .font(.system(size: 28, weight: .light))
                    .frame(width: 280, height: 60)
                    .background(LinearGradient(
                        gradient: Gradient(colors: [Color(red: 30/255, green: 30/255, blue: 30/255), Color(red: 45/255, green: 45/255, blue: 50/255)]), //Display design color
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
              
                    .clipShape(
                        .rect(
                            topLeadingRadius: 20,
                            bottomLeadingRadius: 5,
                            bottomTrailingRadius: 20,
                            topTrailingRadius: 5
                        )
                    )
                
                
                    .foregroundColor(.blue)
                
                
 // device.displayDescription
                Text(device.displayDescription)
                    .font(.caption)
                    .foregroundColor(.white)
            }
            .padding(.vertical, 8)
            .frame(width: 290,height: 95)
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.blue.opacity(0.3), lineWidth: 1.0)
            )
            
            
// Details Selection Nur wenn ausgewählt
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
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(device.isOn ? .green.opacity(0.15) : .red.opacity(0.15))
                            )
                            Spacer()
                            NavigationLink(value: device.id) {
                                Text("Room View")
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.blue)
                                    .cornerRadius(8)
                            }
                        }
      
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(20)
        .frame(width: 350, height: isSelected ? 320 : 220)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 18/255, green: 18/255, blue: 18/255), // Tiefes Schwarz-Anthrazit
                            Color(red: 38/255, green: 38/255, blue: 45/255)  // Kühler Graphitton
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing  // gradient für Schwarten hintergrund
                    )
                )
        )
        
        .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y: 4) //schatten für display (verdeckt leicht das gelb)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(
                    isSelected ? device.iconData.color : (device.isOn ? device.iconData.color.opacity(0.6) : Color.gray.opacity(0.3)),
                    lineWidth: isSelected ? 1.5 : (device.isOn ? 2 : 1)
                )
        )
        .shadow(color: device.isOn ? device.iconData.color.opacity(0.3) : .black.opacity(0.2), radius: 12, x: 0, y: 6)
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
// Preview mit verschiedenen Gerätetypen
        RoomDeviceBox(
            device: .constant(Devices(name: "Tischlampe", type: "Licht", room: "Wohnzimmer", isOn: true)),
            isSelected: false
        )
        
        RoomDeviceBox(
            device: .constant(Devices(name: "Heizung", type: "Heizung", room: "Schlafzimmer", isOn: false)),
            isSelected: true
        )
    }
    .padding()
    .background(
        LinearGradient(colors: [.gray.opacity(0.3), .gray.opacity(0.1)], startPoint: .top, endPoint: .bottom)
    )
}
