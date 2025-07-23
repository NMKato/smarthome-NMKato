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
    
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ForEach(Array(deviceList.enumerated()), id: \.offset) { index, device in
                    BoxViewDevice(
                        
                        device: $deviceList[index],
                        onTap: {
                            onDeviceSelect(device.id)
                            
                            
                        }
                    )
                }
                
           //     .padding()
            }
        }
    }
}
    /*
     #Preview {
     BodySmartHomeView()
     }
     */
