//
//  BodySmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct BodySmartHomeView: View {
   
    @State private var deviceList: [Devices] = []
    
    
    var body: some View {
        BoxViewDevice(deviceName: "Wohnzimmer", deviceType: "Licht")
    }
}

#Preview {
    BodySmartHomeView()
}
