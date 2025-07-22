//
//  MainPageView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct MainPageView: View {
    
    @State private var sharedDeviceList: [Devices] = []
    
    
    var body: some View {
      
        ZStack {
            Color.dark01
                .ignoresSafeArea()
            
            VStack {
                VStack(alignment: .leading) {
                    HStack {
                        Text("Smart Home")
                            .font(.title)
                            .padding(5)
                        
                        Text("...Design your Life")
                            .font(.callout)
                            
                        
                    }
                    
                }
                .frame(width:380, height: 80 )
                .background()
                .cornerRadius(8)
               
                HeaderSmartHomeView(deviceList: $sharedDeviceList)
                
                BodySmartHomeView(
                    deviceList: $sharedDeviceList,
                    onDeviceSelect: { deviceID in
                        print("Gerät ausgewählt: \(deviceID)")
                    }
                )
                
                Spacer()
                
                
                
            }
        }
    }
}
#Preview {
    MainPageView()
}

