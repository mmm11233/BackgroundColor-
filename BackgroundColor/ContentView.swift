//
//  ContentView.swift
//  BackgroundColor
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

struct ButtonModifier: ViewModifier {
    var isEnabled: Bool
    
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .padding()
            .background(isEnabled ? Color.green : Color.gray)
            .foregroundColor(.white)
            .cornerRadius(10)
    }
}

struct ContentView: View {
    @State private var isEnabled = true
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Press Me") {
                print("Button tapped")
            }
            .modifier(ButtonModifier(isEnabled: isEnabled))
            
            Toggle("Enable Button", isOn: $isEnabled)
                .padding()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}


