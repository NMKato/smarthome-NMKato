//
//  BodySmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct BodySmartHomeView: View {
   
    @Binding  var deviceList: [Devices]
    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(deviceList.prefix(3)) {
                    device in BoxViewDevice(deviceName: device.name,
                                            deviceType: device.type)
                }
            }
            .padding()
        }
    }
}
/*
#Preview {
    BodySmartHomeView()
}
*/
