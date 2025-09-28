//
//  ContentView.swift
//  Things2Rem
//
//  Created by KOKUGO CHO on 2025/9/26.
//

import SwiftUI

struct HomeView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // First Tab
            MenuView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag(0)
            
            
        }
        .accentColor(.blue) // Custom tab color
    }
}


#Preview {
    HomeView()
}
