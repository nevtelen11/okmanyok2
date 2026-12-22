//
//  ContentView.swift
//  Okmanyok
//
//  Created by anevtelen MacBook-ja on 2026. 12. 15..
//

import SwiftUI
import PhotosUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
                CardView()
                    .tabItem {
                        Label("Card", systemImage: "person.text.rectangle.fill")
                    }
        }
        
        .padding()
    }
    
}

#Preview {
    ContentView()
}
