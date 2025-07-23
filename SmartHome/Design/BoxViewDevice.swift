//
//  BoxViewDevice.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct BoxViewDevice: View {
   
    @Binding var device: Devices
    let onTap: () -> Void
   //     let item: BoxViewDevice
        
    var body: some View {
           HStack(spacing: 15) {
               // Icon links
               Image(systemName: device.iconData.icon)
                   .foregroundColor(device.iconData.color)
                   .font(.title2)
                   .frame(width: 30)
               
               // Text in der Mitte
               VStack(alignment: .leading, spacing: 2) {
                   Text(device.name)
                       .font(.headline)
                       .fontWeight(.medium)
                       .foregroundColor(.black)
                   
                   Text(device.type)
                       .font(.subheadline)
                       .foregroundColor(.gray)
               }
               
               Spacer()
               
               // Toggle Switch rechts
               Toggle("", isOn: $device.isOn)
                   .scaleEffect(0.8)
           }
           .padding(.horizontal, 20)
           .padding(.vertical, 12)
           .background(Color.white)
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
           .padding(5)
           .onTapGesture {
               onTap()
           }
       }
        
   }
/*
#Preview {
    BoxViewDevice( deviceName: "wohnzimmer", deviceType: "Licht")
}
            
    */


