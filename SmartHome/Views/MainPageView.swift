//
//  MainPageView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct MainPageView: View {
    
    @State private var sharedDeviceList: [Devices] = []
    @State private var selectedDeviceID: UUID? = nil
    @State private var viewMode: ViewMode = .compact
    @State private var navigationPath = NavigationPath()
   
    
    enum ViewMode {
        case compact    // BoxViewDevice (klein)
        case detailed   // RoomDeviceBox (groß)
    }
    
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            
            ZStack {
                Color.dark01
                Image("Smarthome01")
                    .resizable()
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
                    .frame(width:385, height: 80 )
                    .background()
                    .clipShape(
                        .rect(
                            topLeadingRadius: 20,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 0,
                            topTrailingRadius: 20
                        )
                    )
                    
                    HeaderSmartHomeView(deviceList: $sharedDeviceList)
                    
                    if viewMode == .compact {
                        
                        
                        BodySmartHomeView(
                            deviceList: $sharedDeviceList,
                            onDeviceSelect: { deviceID in
                                selectedDeviceID = deviceID
                                viewMode = .detailed  // Wechsel zur Detail Ansicht
                            }
                        )
                        
                    } else {
                        
                        
                        VStack(spacing: 1) {
                            // Zurück Button
                            HStack {
                                Button(action: {
                                    
                                    viewMode = .compact
                                    selectedDeviceID = nil
                                }) {
                                    HStack() {
                                        Image(systemName: "chevron.left")
                                            .font(.title2)
                                        Text("Zurück zur Übersicht")
                                            .font(.headline)
                                    }
                                    .foregroundColor(.blue)
                                }
                                Spacer()
                            }
                            .padding(.horizontal)
                            .padding(.top, 8)
                            
                            // ScrollView für große Boxen
                            
                            VStack(spacing: 20) {
                                ForEach(Array(sharedDeviceList.enumerated()), id: \.offset) { index, device in
                                    if selectedDeviceID == device.id {
                                        RoomDeviceBox(
                                            device: $sharedDeviceList[index],
                                            isSelected: true
                                        )
                                        .onTapGesture {
                                            viewMode = .compact
                                            selectedDeviceID = nil
                                        }
                                    }
                                }
                            }
                            .padding()
                            
                        }
                    }
                    
                    Spacer()
                }
                
            }
            VStack(alignment: .center) {
                HStack {
                    
                    Text("Design your Life")
                        .font(.callout)
                    
                    
                    Spacer()
                    
                    NavigationLink(value: selectedDeviceID) {
                        Text("Room View")
                            .font(.title3)
                            .shadow(radius: 3)
                            .foregroundColor(.white)
                            .padding(5)
                            .frame(width:160,height: 40)
                            .background(selectedDeviceID != nil ? Color.mainBackgroung : Color.gray)
                            .cornerRadius(20)
                            .shadow(radius: 4)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(selectedDeviceID != nil ? Color.blue : Color.mainBackgroung, lineWidth: 1.5)
                        )
                    }
                    .disabled(selectedDeviceID == nil)
                        
                    
                }
                .padding()
                
                
            }
            .frame(width:385, height: 80 )
            .background()
            .clipShape(
                .rect(
                    topLeadingRadius: 0,
                    bottomLeadingRadius: 20,
                    bottomTrailingRadius: 20,
                    topTrailingRadius: 0
                )
            )
            
            .navigationDestination(for: UUID.self) { deviceID in
                RoomView(
                    deviceList: $sharedDeviceList,
                    selectedDeviceId: deviceID
                )
            }
            
        }
    }
    
}

#Preview {
    MainPageView()
}

