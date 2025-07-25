//
//  MenuView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 24.07.25.
//

import SwiftUI

struct MenuView: View {
    @State private var sharedDeviceList: [Devices] = []
    
    init() {
        
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.mainBackgroung
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            // Tab 1: Home
            MainPageView(deviceList: $sharedDeviceList)
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            // Tab 2: Räume
            RoomsView(deviceList: $sharedDeviceList)
                .tabItem {
                    Image(systemName: "building.2.fill")
                    Text("Räume")
                }
                .tag(1)
        }
        .accentColor(.black)
    }
}

#Preview {
    MenuView()
}
