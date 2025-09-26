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
            FirstView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag(0)
            
            // Second Tab
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
                .tag(1)
            
            // Third Tab
            ProfileView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Profile")
                }
                .tag(2)
            WebPageView()
                .tabItem {
                    Image(systemName: "safari")
                    Text("WebPage")
                }
                .tag(3)
        }
        .accentColor(.blue) // Custom tab color
    }
}

// Sample Views for each tab
struct FirstView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Home Screen")
                    .font(.largeTitle)
                    .padding()
                
                List {
                    Text("Item 1")
                    Text("Item 2")
                    Text("Item 3")
                }
            }
            .navigationTitle("Home")
        }
    }
}

struct SearchView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Search Screen")
                    .font(.largeTitle)
                    .padding()
                
                Button("Search Something") {
                    // Search action
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
            .navigationTitle("Search")
        }
    }
}

struct ProfileView: View {
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.gray)
                
                Text("John Doe")
                    .font(.title)
                
                Text("john.doe@example.com")
                    .foregroundColor(.gray)
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    HomeView()
}
