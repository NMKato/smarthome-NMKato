//
//  RoomGroupingHelper.swift
//  SmartHome
//
//  Created by Nikolas Kato on 25.07.25.
//

import Foundation


struct RoomDeviceGroup {
    let room: String
    let deviceType: String
    let devices: [Devices]
    
    var allDevicesOn: Bool {
        return !devices.isEmpty && devices.allSatisfy { $0.isOn }
    }
    
    var someDevicesOn: Bool {
        return devices.contains { $0.isOn }
    }
    
    var deviceCount: Int {
        return devices.count
    }
}

class RoomGroupingHelper {
    static func groupDevicesByRoomAndType(_ devices: [Devices]) -> [RoomDeviceGroup] {
// Nach Raum und Typ gruppieren
        let grouped = Dictionary(grouping: devices) { device in
            "\(device.room)-\(device.type)"
        }
        
// In RoomDeviceGroup umwandeln
        return grouped.compactMap { (key, deviceList) in
            let components = key.split(separator: "-")
            guard components.count == 2 else { return nil }
            
            return RoomDeviceGroup(
                room: String(components[0]),
                deviceType: String(components[1]),
                devices: deviceList
            )
        }.sorted { first, second in
// Erst nach Raum, dann nach Typ sortieren
            if first.room == second.room {
                return first.deviceType < second.deviceType
            }
            return first.room < second.room
        }
    }
}
