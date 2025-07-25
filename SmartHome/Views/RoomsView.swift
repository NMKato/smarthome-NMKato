//
//  RoomsView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 24.07.25.
//

import SwiftUI

struct RoomsView: View {
    @Binding var deviceList: [Devices]
    
    private var roomGroups: [RoomDeviceGroup] {
        return RoomGroupingHelper.groupDevicesByRoomAndType(deviceList)
    }
    
    var body: some View {
        
        ZStack {
            
           
           
            
            NavigationView {
                
                ScrollView {
                    
                    LazyVStack(spacing: 16) {
                        
                        ForEach(roomGroups, id: \.room) { group in
                            MultiRoomBox(
                                group: group,
                                onToggle: { isOn in
                                    toggleAllDevicesInGroup(group, isOn: isOn)
                                }
                            )
                        }
                    }
                    .padding()
                }
                
                .navigationTitle("Multi-Rooms Ein/Aus")
                .font(.title2)
                .foregroundStyle(.white)
                .background(Image("Smarthome01")
                    .resizable()
                    .ignoresSafeArea()
                    .scaledToFill()
                    
                )
                
                
                
            }
          
            
        }
       
       
    }
    
    private func toggleAllDevicesInGroup(_ group: RoomDeviceGroup, isOn: Bool) {
        
// Alle Geräte in der Gruppe umschalten
        
        for device in group.devices {
            if let index = deviceList.firstIndex(where: { $0.id == device.id }) {
                deviceList[index].isOn = isOn
            }
        }
    }
}

#Preview {
    RoomsView(deviceList: .constant([]))
}
