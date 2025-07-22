//
//  RoomView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct RoomView: View {
    @Binding var deviceList: [Devices]
    
    
    
    var body: some View {
       
        ScrollView {
            VStack(spacing: 20) {
                // HeaderView
                Text("HeaderSmartHomeView")
                
                Spacer()
            }
            .padding()
        }
        
        .background(Color.backgroundLight.ignoresSafeArea())
      //  RoomDeviceBox()
    }
    
    
    private var headerView:some View {
        HStack {
            Text("Räume")
                .font(.title)
                .fontWeight(.bold)
            Spacer()
            
            Text("\(deviceList.count) Geräte")
                            .font(.caption)
                            .foregroundColor(.secondary)
        }
    }
}


#Preview {
    RoomView(deviceList: .constant([
        Devices(name: "Wohnzimmer Lampe", type: "Licht", room: "Wohnzimmer", isOn: true),
        Devices(name: "Küche Licht", type: "Licht", room: "Küche", isOn: false),
        Devices(name: "Heizung", type: "Heizung", room: "Schlafzimmer", isOn: true)
    ]))
}
