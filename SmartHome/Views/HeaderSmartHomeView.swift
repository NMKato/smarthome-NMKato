//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct HeaderSmartHomeView: View {
    @State var imputText: String = ""
    @State private var deviceList:[Devices] = []
    @State private var selectedTypes: String = "Licht"
    @State private var inputRoom: String = ""
    let deviceTypes = ["Licht","Heizung","Türschloss"]
    
    
    var body: some View {
        
        
        
        ZStack {
            Color.backgroundLight
                .ignoresSafeArea()
            VStack(alignment: .leading) {
                HStack {
                    Text("Smart Home")
                        .font(.title)
                    
                    Text("...Design your Life")
                        .font(.callout)
                        .foregroundColor(.blue)
                        
                }
                HStack {
                    
                    TextField("Gerätenamen..",text: $imputText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 250, height: 27)
                        .foregroundColor(.white)
                    VStack(alignment: .leading, spacing: 0) {
                        
                        
                        ScrollView(.vertical,showsIndicators: false) {
                            
                            VStack() {
                                
                                ForEach(deviceTypes, id: \.self) { type in
                                    Text(type)
                                        .padding(8)
                                    
                                        .cornerRadius(8)
                                        .onTapGesture { selectedTypes = type
                                            
                                        }
                                }
                            }
                        }
                        .frame(width: 120,height: 33)
                        .background()
                        .cornerRadius(4)
                    }
                    //    Divider()
                    
                }
                HStack() {
                    TextField("Geräteraum..", text: $inputRoom)
                        .textFieldStyle(.roundedBorder)
                        .frame(maxWidth: 250, )
                    ZStack {
                        VStack(alignment: .leading, spacing: 0) {
                            
                            
                            
                            
                            Button() {
                                print("Hinzufügen")
                            }label: {
                                
                                
                                Text("Hinzufügen")
                                    .frame(width: 120,height: 33)
                                    .background()
                                    .cornerRadius(4)
                                    
                            }
                        }
                    }
                }
                VStack{
                Text("______________________________________________________")
                        .foregroundColor(.primary)
                        .font(.footnote)
                        .shadow(radius: 5)
                }
            
            }
            
        }
    }
}

#Preview {
    HeaderSmartHomeView()
}
