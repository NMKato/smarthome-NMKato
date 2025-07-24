//
//  SmartHomeView.swift
//  SmartHome
//
//  Created by Nikolas Kato on 21.07.25.
//

import SwiftUI

struct HeaderSmartHomeView: View {
    @Binding var deviceList: [Devices]
    @StateObject private var viewModel = HeaderViewModel()
    
    var body: some View {
        VStack {
            Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 8) {
                
              
                GridRow {
                    Text("+ Neues Gerät Hinzufügen")
                        .font(.caption)
                        .frame(width: 200, alignment: .leading)
                        .gridColumnAlignment(.leading)
                    
                    Text("Geräte type wählen")
                        .font(.caption)
                        .frame(width: 120, alignment: .center)
                }
                
          
                GridRow {
                    TextField("Gerätename...", text: $viewModel.deviceName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 200, height: 27)
                    
                    Picker("Type", selection: $viewModel.selectedType) {
                        ForEach(viewModel.deviceTypes, id: \.self) { type in
                            Text(type).tag(type)
                                .foregroundColor(.dark01)
                                .font(.callout)
                        }
                    }
                    .pickerStyle(WheelPickerStyle())
                    .frame(width: 120, height: 38)
                    .background(Color.white)
                    .cornerRadius(8)
                    .shadow(radius: 4)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.blue, lineWidth: 1)
                    )
                }
                
             
                GridRow {
                    TextField("Geräteraum...", text: $viewModel.deviceRoom)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 200, height: 27)
                    
                    Button {
                        if let newDevice = viewModel.validateAndAddDevice() {
                            deviceList.append(newDevice)
                        }
                    } label: {
                        Text("Hinzufügen")
                            .frame(width: 120, height: 33)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(4)
                            .shadow(radius: 4)
                    }
                }
            }
            
// Error Message
            if viewModel.showValidationError {
                Text(viewModel.errorMessage)
                    .font(.caption)
                    .foregroundColor(.red)
                    .padding(.top, 8)
                    .transition(.opacity)
            }
        }
        .frame(width: 385, height: viewModel.showValidationError ? 220 : 200)
        .background(Color.mainBackgroung)
        .clipShape(
            .rect(
                topLeadingRadius: 0,
                bottomLeadingRadius: 20,
                bottomTrailingRadius: 20,
                topTrailingRadius: 0
            )
        )
        .shadow(radius: 4)
        .animation(.easeInOut(duration: 0.3), value: viewModel.showValidationError)
    }
}
/*
#Preview {
    HeaderSmartHomeView()
}
*/
