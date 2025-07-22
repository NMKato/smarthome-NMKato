//
//  BoxViewDevice.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct BoxViewDevice: View {
    @State private var isOn: Bool = false
      let deviceName: String
      let deviceType: String
   
   //     let item: BoxViewDevice
        
    var body: some View {
           HStack(spacing: 15) {
               // Icon links
               Image(systemName: "lightbulb.fill")
                   .font(.title2)
                   .foregroundColor(.black)
                   .frame(width: 30)
               
               // Text in der Mitte
               VStack(alignment: .leading, spacing: 2) {
                   Text(deviceName)
                       .font(.headline)
                       .fontWeight(.medium)
                       .foregroundColor(.black)
                   
                   Text(deviceType)
                       .font(.subheadline)
                       .foregroundColor(.gray)
               }
               
               Spacer()
               
               // Toggle Switch rechts
               Toggle("", isOn: $isOn)
                   .scaleEffect(0.8)
           }
           .padding(.horizontal, 20)
           .padding(.vertical, 15)
           .background(Color.white)
           .cornerRadius(16)
           .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
           .overlay(
               //  Rahmen
               RoundedRectangle(cornerRadius: 16)
                   .stroke(Color.purple, lineWidth: 1)
           )
           .padding(5)
       }
        
   }
#Preview {
    BoxViewDevice( deviceName: "wohnzimmer", deviceType: "Licht")
}
            
    


