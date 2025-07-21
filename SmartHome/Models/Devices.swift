//
//  Devices.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import Foundation
struct Devices: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let room: String
    let isOn: Bool
}
