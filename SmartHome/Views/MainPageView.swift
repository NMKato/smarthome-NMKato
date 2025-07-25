//
//  MainPageView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct MainPageView: View {
    
    @Binding var deviceList: [Devices]
    @State private var selectedDeviceID: UUID? = nil
    @State private var viewMode: ViewMode = .compact
    @State private var navigationPath = NavigationPath()
    @State private var deviceToDelete: Devices? = nil
    @State private var showDeleteConfirmation = false
    @State private var isHeaderCollapsed = false
    @State private var scrollOffset: CGFloat = 0
    @State private var deviceToEdit: Devices? = nil
    @State private var showEditSheet = false
    @State private var editName: String = ""
    @State private var editRoom: String = ""
    
    enum ViewMode {
        case compact    // BoxViewDevice (klein)
        case detailed   // RoomDeviceBox (groß)
    }
    
    private func deleteDevice(_ device: Devices) {
// Selection zurücksetzen
        if let selectedID = selectedDeviceID,
           selectedID == device.id {
            selectedDeviceID = nil
            viewMode = .compact
        }
        
        
        withAnimation(.easeInOut(duration: 0.3)) {
            if let index = deviceList.firstIndex(where: { $0.id == device.id }) {
                deviceList.remove(at: index)
            }
        }
    }
    
    
    
    private func confirmDelete(_ device: Devices) {
        deviceToDelete = device
        showDeleteConfirmation = true
    }
    
    private func confirmEdit(_ device: Devices) {
        deviceToEdit = device
        editName = device.name
        editRoom = device.room
        showEditSheet = true
    }
    
    private func editDevice() {
        guard let deviceToEdit = deviceToEdit,
              let index = deviceList.firstIndex(where: { $0.id == deviceToEdit.id }) else {
            return
        }
        
// Validation
        let trimmedName = editName.trimmingCharacters(in: .whitespaces)
        let trimmedRoom = editRoom.trimmingCharacters(in: .whitespaces)
        
        guard !trimmedName.isEmpty && !trimmedRoom.isEmpty else {
            return
        }
        
// Device updaten neues Device mit alter ID erstellen
        var updatedDevice = deviceToEdit
        updatedDevice = Devices(
            name: trimmedName,
            type: deviceToEdit.type,
            room: trimmedRoom,
            isOn: deviceToEdit.isOn
        )
        
        // In der Liste ersetzen
        deviceList[index] = updatedDevice
        
        // Sheet schließen
        showEditSheet = false
        self.deviceToEdit = nil
    }
    var body: some View {
        NavigationStack(path: $navigationPath) {
            
            ZStack {
                Color.dark01
                Image("Smarthome01")
                    .resizable()
                    .scaledToFill()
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
                            bottomTrailingRadius: 20,
                            topTrailingRadius: 20
                        )
                    )
                    
                    if !isHeaderCollapsed {
                        HeaderSmartHomeView(deviceList: $deviceList)
                            .transition(.move(edge: .top).combined(with: .opacity))
                    }
                    
                    if viewMode == .compact {
                        BodySmartHomeView(
                            deviceList: $deviceList,
                            onDeviceSelect: { deviceID in
                                selectedDeviceID = deviceID
                                viewMode = .detailed
                            },
                            onDeviceDelete: {device in
                                confirmDelete(device)
                            },
                            onDeviceEdit: { device in
                                confirmEdit(device)
                            },
                            
                            
                            onScrollOffsetChange: { offset in
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    if deviceList.count > 0 && offset < 100 {
                                        isHeaderCollapsed = true
                                    } else if offset > 150 {
                                        isHeaderCollapsed = false
                                    }
                                }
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
                                ForEach(deviceList, id: \.id) { device in
                                    if selectedDeviceID == device.id,
                                       let index = deviceList.firstIndex(where: { $0.id == device.id }) {
                                        RoomDeviceBox(
                                            device: $deviceList[index],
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
                if isHeaderCollapsed {
                    VStack {
                        HStack {
                            Spacer()
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.4)) {
                                    isHeaderCollapsed = false
                                }
                            }) {
                                Image(systemName: "plus.square.fill")
                                    .font(.title2)
                                    .foregroundColor(.blue)
                                    .frame(width: 25, height: 25)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 15))
                                    .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
                            }
                            .padding(.trailing, 20)
                            .padding(.top, 15)
                        }
                        Spacer()
                    }
                }
                
                
            }
            
            
            
            
            .navigationDestination(for: UUID.self) { deviceID in
                RoomView(
                    deviceList: $deviceList,
                    selectedDeviceId: deviceID
                )
            }
            
        }
        .alert("Gerät löschen", isPresented: $showDeleteConfirmation) {
            
            Button("Abbrechen", role: .cancel) {
                deviceToDelete = nil
            }
            
            
            Button("Löschen", role: .destructive) {
                if let device = deviceToDelete {
                    deleteDevice(device)
                }
                deviceToDelete = nil
            }
            
        } message: {
            if let device = deviceToDelete {
                Text("Möchten Sie `\(device.name)` wirklich löschen? Diese Aktion kann nicht rückgangig gemacht werden!")
            }
        }
        .sheet(isPresented: $showEditSheet) {
            
          
            VStack {
                Text("Gerät bearbeiten")
                
                TextField("Name", text: $editName)
                    .textFieldStyle(.roundedBorder)
                TextField("Raum", text: $editRoom)
                    .textFieldStyle(.roundedBorder)
                Button("Speichern") {
                    editDevice()
                }
            }
            
            .padding()
            .background(Color.mainBackgroung)
            .frame(width: 385, height: .infinity)
            .cornerRadius(20)
        }
        
    }
    
    
}


#Preview {
    MainPageView(deviceList: .constant([
        Devices(name: "Test Licht", type: "Licht", room: "Wohnzimmer", isOn: true),
        Devices(name: "Test Heizung", type: "Heizung", room: "Wohnzimmer", isOn: false)
    ]))
    
}
