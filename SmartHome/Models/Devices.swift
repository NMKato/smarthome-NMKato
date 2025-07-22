//
//  Devices.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import Foundation
import SwiftUICore

struct Devices: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let room: String
    var isOn: Bool
    
    
    var iconData:(icon: String, color: Color) {
        switch self.type {
        case "Licht":
            return ("lightbulb.fill", .yellow)
            
        case "Heizung":
            return ("thermometer", .red)
        case "Türschloss":
            return ("lock.fill", .gray)
        default:
            return ("house.fill", .gray)
        }
    }
}
    
    
    
    
