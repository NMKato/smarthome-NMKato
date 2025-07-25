//
//  MultiRoomBox.swift
//  SmartHome
//
//  Created by Nikolas Kato on 25.07.25.
//

import SwiftUI


struct MultiToggle: View {
    @Binding var isOn: Bool  
    var onColor: Color = .blue
    var offColor: Color = .gray
    var onToggle: ((Bool) -> Void)? = nil
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.2)) {
                isOn.toggle()
            }
            onToggle?(isOn)
        }) {
            RoundedRectangle(cornerRadius: 12)
                .fill(isOn ? onColor : offColor)
                .frame(width: 40, height: 24)
                .overlay(
                    Circle()
                        .fill(.white)
                        .frame(width: 18, height: 18)
                        .offset(x: isOn ? 8 : -8)
                        .animation(.easeInOut(duration: 0.2), value: isOn)
                )
        }
    }
}

struct MultiRoomBox: View {
    let group: RoomDeviceGroup
    let onToggle: (Bool) -> Void
    
    @State private var isToggleOn: Bool = false
    
    
    
    
    var body: some View {
        
        
        
        VStack(spacing: 12) {
// Header
            HStack {
                Text(group.room)
                    .foregroundColor(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                Spacer()
                Text("\(group.deviceCount) Geräte")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
// Device Type
            HStack {
// Icon für Gerätetyp
                Image(iconForDeviceType(group.deviceType))
                    .resizable()
                    .aspectRatio(contentMode: .fit)                      
                    .frame(width: 40, height: 40)
                    .cornerRadius(8)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Raumsteuerung \(group.deviceType)")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(group.room)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
    // Toggle
                MultiToggle(
                    isOn: $isToggleOn,
                    onColor: colorForDeviceType(group.deviceType),
                    offColor: .gray
                ) { isOn in
                    onToggle(isOn)
                }
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(
                .rect(
                    topLeadingRadius: 20,
                    bottomLeadingRadius: 5,
                    bottomTrailingRadius: 20,
                    topTrailingRadius: 5
                )
            )
            .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
            
           
            .frame(width: 385
                   , height: 70)
            .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        }
        .padding(.horizontal)
        
        .onAppear {
            updateToggleState()
        }
        .onChange(of: group.allDevicesOn) { _, _ in
            updateToggleState()
        }
    }
    
    private func updateToggleState() {
        isToggleOn = group.allDevicesOn
    }
    
    private func iconForDeviceType(_ type: String) -> String {
        switch type {
        case "Licht":
            return "Licht02"
        case "Heizung":
            return "Heizung02"
        case "Türschloss":
            return "Türschloss02"
        case "Garage":
            return "Garage02"
        default:
            return "house.fill"
        }
    }
    
    
    
    private func colorForDeviceType(_ type: String) -> Color {
        switch type {
        case "Licht":
            return .yellow
        case "Heizung":
            return .orange
        case "Türschloss":
            return .blue
        case "Garage":
            return .green
        default:
            return .gray
        }
    }
}

#Preview {
    MultiRoomBox(
        group: RoomDeviceGroup(
            room: "Wohnzimmer",
            deviceType: "Licht",
            devices: []
        ),
        onToggle: { _ in }
    )
}
