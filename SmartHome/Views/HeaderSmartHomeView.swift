//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct HeaderSmartHomeView: View {
    @State var imputText: String = ""
    @Binding  var deviceList:[Devices] 
    @State private var selectedTypes: String = "Licht"
    @State private var inputRoom: String = ""
    let deviceTypes = ["Licht","Heizung","Türschloss","Garage"]
    
    
    var body: some View {
        
        
        
        
        Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 8) {
                
                // Reihe 1: Überschriften
                GridRow {
                    Text("+ Neues Gerät Hinzufügen")
                        .font(.caption)
                        .frame(width: 200, alignment: .leading)
                        .gridColumnAlignment(.leading)
                    
                    Text("Geräte type wählen")
                        .font(.caption)
                        .frame(width: 120, alignment: .center)
                     
                }
                // Reihe 2: TextField + Picker
                   GridRow {
                       TextField("Gerätename...", text: $imputText)
                           .textFieldStyle(RoundedBorderTextFieldStyle())
                           .frame(width: 200, height: 27)
                       
                       Picker("Type", selection: $selectedTypes) {
                           ForEach(deviceTypes, id: \.self) { type in
                               Text(type).tag(type)
                                   .foregroundColor(.dark01)
                                   .font(.callout)
                           }
                       }
                       .pickerStyle(WheelPickerStyle())
                       .frame(width: 120, height: 38)
                       .background(Color.white)
                       .cornerRadius(8)
                       .shadow(radius: 4)
                       .overlay(
                           RoundedRectangle(cornerRadius: 8)
                               .stroke(Color.blue, lineWidth: 1)
                       )
                   }
                   
                   // Reihe 3: Raum + Button
                   GridRow {
                       TextField("Geräteraum...", text: $inputRoom)
                           .textFieldStyle(.roundedBorder)
                           .frame(width: 200, height: 27)
                       
                       Button {
                           print("Hinzufügen")
                           
                           let newDevice = Devices(
                               name: imputText,
                               type: selectedTypes,
                               room: inputRoom,
                               isOn: false
                           )
                           
                           deviceList.append(newDevice)
                           
                           imputText = ""
                           inputRoom = ""
                       } label: {
                           Text("Hinzufügen")
                               .frame(width: 120, height: 33)
                               .background(Color.blue)
                               .foregroundColor(.white)
                               .cornerRadius(4)
                               .shadow(radius: 4)
                       }
                   }
               }
            .frame(width: 385, height: 200)
            .background(Color.mainBackgroung)
            .clipShape(
                .rect(
                    topLeadingRadius: 0,
                    bottomLeadingRadius: 20,
                    bottomTrailingRadius: 20,
                    topTrailingRadius: 0
                )
            )
            .shadow(radius: 4)
            
            
           
        
        
    }
}
/*
#Preview {
    HeaderSmartHomeView()
}
*/
