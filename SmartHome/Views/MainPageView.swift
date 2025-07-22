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
    
    enum ViewMode {
        case compact    // BoxViewDevice (klein)
        case detailed   // RoomDeviceBox (groß)
    }
    
    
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
                        ScrollView {
                            VStack(spacing: 20) {
                                ForEach(Array(sharedDeviceList.enumerated()), id: \.offset) { index, device in
                                    RoomDeviceBox(
                                        device: $sharedDeviceList[index],
                                        isSelected: selectedDeviceID == device.id
                                    )
                                    .onTapGesture {
                                        
                                        viewMode = .compact
                                        selectedDeviceID = nil
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
                
                Spacer()
            }
        }
    }
}

#Preview {
    MainPageView()
}

