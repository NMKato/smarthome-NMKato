//
//  RoomsView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 24.07.25.
//

import SwiftUI

struct RoomsView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Räume Übersicht")
                    .font(.title)
                    .padding()
                
                Text("Hier kommen alle Räume hin")
                    .foregroundColor(.gray)
                
                Spacer()
            }
            .navigationTitle("Räume")
        }
    }
}

#Preview {
    RoomsView()
}
