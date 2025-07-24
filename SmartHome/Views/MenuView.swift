//
//  MenuView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 24.07.25.
//

import SwiftUI

struct MenuView: View {
    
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
            MainPageView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(0)
            
            // Tab 2: Räume
            RoomsView()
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
