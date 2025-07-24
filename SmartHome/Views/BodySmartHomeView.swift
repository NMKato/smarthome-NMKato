//
//  BodySmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct BodySmartHomeView: View {
    
    
    @Binding  var deviceList: [Devices]
    let onDeviceSelect: (UUID) -> Void
    let onDeviceDelete: (Devices) -> Void
    let onDeviceEdit: (Devices) -> Void  
    let onScrollOffsetChange: (CGFloat) -> Void
    
    
    var body: some View {
        List {
            ForEach(deviceList, id: \.id) { device in
                if let index = deviceList.firstIndex(where: { $0.id == device.id }) {
                    BoxViewDevice(
                        device: $deviceList[index],
                        onTap: {
                            onDeviceSelect(device.id)
                        }
                    )
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                       
                        Button("Bearbeiten") {
                            onDeviceEdit(device)  
                        }
                        .tint(.orange)
                        
                        Button("Löschen", role: .destructive) {
                            onDeviceDelete(device)
                        }
                    }
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(
            GeometryReader { geometry in
                Color.clear.preference(
                    key: ScrollOffsetPreferenceKey.self,
                    value: geometry.frame(in: .global).minY
                )
            }
        )
        .onPreferenceChange(ScrollOffsetPreferenceKey.self) { value in
            onScrollOffsetChange(value)
        }
    }
        
    
    private func deleteDevices(at offsets: IndexSet) {
        for index in offsets {
            let device = deviceList[index]  
            onDeviceDelete(device)
        }
    }
    
}
struct ScrollOffsetPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}
    /*
     #Preview {
     BodySmartHomeView()
     }
     */
