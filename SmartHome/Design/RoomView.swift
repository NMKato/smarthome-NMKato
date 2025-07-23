//
//  RoomView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct RoomView: View {
    @Binding var deviceList: [Devices]
    let selectedDeviceId: UUID
    
//  ViewModel nur noch für Helper-Funktionen (nicht für State!)
    @StateObject private var viewModel = RoomViewModel()
    
// Device finden über ViewModel Helper
    private var selectedDevice: Devices? {
        viewModel.findDevice(with: selectedDeviceId, in: deviceList)
    }
    
//  Device Index für direkte Bindings
    private var deviceIndex: Int? {
        viewModel.findDeviceIndex(with: selectedDeviceId, in: deviceList)
    }
    
    var body: some View {
        VStack(spacing: 20) {
            
// Prüfen ob Gerät gefunden wurde
            if let device = selectedDevice {
                
// Titel mit Gerätename
                Text(device.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
// ViewModel für Text Logic verwenden
                Text(viewModel.subtitleText(for: device.type))
                    .font(.headline)
                
// Hauptanzeige Box
                VStack {
// Device Properties direkt verwenden
                    Text(device.displayValue)
                        .font(.system(size: 48, weight: .light))
                        .frame(width: 190, height: 60)
                        .background(Color.black)
                        .clipShape(
                            .rect(
                                topLeadingRadius: 20,
                                bottomLeadingRadius: 5,
                                bottomTrailingRadius: 20,
                                topTrailingRadius: 5
                            )
                        )
                        .foregroundColor(.blue)
                    
// Device Properties direkt verwenden
                    Text(device.displayDescription)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.black, lineWidth: 1.0)
                )
                
// Dynamische Steuerung basierend auf Gerätetyp
                VStack(alignment: .leading, spacing: 10) {
// ViewModel für Text-Logic verwenden
                    Text(viewModel.controlTitle(for: device.type))
                        .font(.headline)
                    
                    controlView(for: device.type)
                }
                
// Geräteinformationen
                HStack {
                    Text("Gerätetyp:")
                        .fontWeight(.medium)
                    Spacer()
                    Text(device.type)
                        .foregroundColor(.blue)
                        .fontWeight(.semibold)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(8)
                
            } else {
// Fallback wenn Gerät nicht gefunden
                VStack {
                    Text("Gerät nicht gefunden")
                        .font(.title)
                        .foregroundColor(.red)
                    
                    Text("ID: \(selectedDeviceId)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
        }
        .padding()
        .onAppear {
// Initialization von Device Properties
            
            if let device = selectedDevice, let index = deviceIndex {
                // Lock State aus Device übernehmen (falls nötig für UI-Sync)
                // Aber eigentlich nicht mehr nötig, da wir direkt Device Properties verwenden
            }
        }
        .background {
            Image("Smarthome01")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
    }
    
    // MARK: - Control Views
    
    @ViewBuilder
    private func controlView(for deviceType: String) -> some View {
        if let index = deviceIndex {
            switch deviceType {
            case "Licht":
                lightControlView(deviceIndex: index)
            case "Heizung":
                heatingControlView(deviceIndex: index)
            case "Türschloss", "Garage":
                lockControlView(for: deviceType, deviceIndex: index)
            default:
                Text("Keine Steuerung für diesen Gerätetyp verfügbar")
                    .font(.callout)
                    .foregroundColor(.gray)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)
            }
        } else {
            Text("Gerät nicht gefunden")
                .font(.callout)
                .foregroundColor(.red)
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(8)
        }
    }
    
// Licht Control mit direktem Device Binding
    
    private func lightControlView(deviceIndex: Int) -> some View {
        VStack(spacing: 15) {
            VStack {
                HStack {
                    Text("Warm")
                        .font(.caption)
                        .foregroundColor(.orange)
                    Spacer()
                    Text("Kalt")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
                
// Direktes Binding an Device Property!
                Slider(value: $deviceList[deviceIndex].lightTemperature, in: 2000...6000, step: 100)
                    .accentColor(viewModel.colorForTemperature(deviceList[deviceIndex].lightTemperature))
                    .background(
                        LinearGradient(
                            colors: [.orange, .yellow, .white, .blue],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                        .frame(height: 4)
                        .cornerRadius(2)
                    )
                
                HStack {
                    Text("2000K")
                        .font(.caption2)
                        .foregroundColor(.gray)
                    Spacer()
                    Text("6000K")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(8)
        }
    }
    
// Heizung Control mit direktem Device Binding
    
    private func heatingControlView(deviceIndex: Int) -> some View {
        VStack(spacing: 15) {
// Direktes Binding an Device Property!
            
            Slider(value: $deviceList[deviceIndex].heatingTemperature, in: 6...35, step: 0.5)
                .accentColor(.red)
            
            HStack {
                Text("6°C")
                    .font(.caption2)
                    .foregroundColor(.gray)
                Spacer()
                Text("35°C")
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
    }
    
// Lock Control mit direktem Device Binding
    
    private func lockControlView(for deviceType: String, deviceIndex: Int) -> some View {
        HStack {
            Button(action: {
//Direkte Device Property Änderung!
                deviceList[deviceIndex].lockState = false
                deviceList[deviceIndex].isOn = false
            }) {
                HStack {
                    Image(systemName: deviceType == "Garage" ? "arrow.down" : "lock.fill")
                    Text(deviceType == "Garage" ? "Schließen" : "Verschließen")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(deviceList[deviceIndex].lockState ? Color.gray.opacity(0.3) : Color.red.opacity(0.2))
                .foregroundColor(deviceList[deviceIndex].lockState ? .gray : .red)
                .cornerRadius(8)
            }
            
            Button(action: {
// Direkte Device Property Änderung !
                deviceList[deviceIndex].lockState = true
                deviceList[deviceIndex].isOn = true
            }) {
                HStack {
                    Image(systemName: deviceType == "Garage" ? "arrow.up" : "lock.open.fill")
                    Text(deviceType == "Garage" ? "Öffnen" : "Aufschließen")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(deviceList[deviceIndex].lockState ? Color.green.opacity(0.2) : Color.gray.opacity(0.3))
                .foregroundColor(deviceList[deviceIndex].lockState ? .green : .gray)
                .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(8)
    }
}

#Preview {
    RoomView(
        deviceList: .constant([
            Devices(name: "Wohnzimmer Lampe", type: "Licht", room: "Wohnzimmer", isOn: true),
            Devices(name: "Küche Licht", type: "Licht", room: "Küche", isOn: false),
            Devices(name: "Heizung", type: "Heizung", room: "Schlafzimmer", isOn: true),
            Devices(name: "Haustür", type: "Türschloss", room: "Eingang", isOn: false),
            Devices(name: "Garage Tor", type: "Garage", room: "Garage", isOn: false)
        ]),
        selectedDeviceId: UUID()
    )
}
