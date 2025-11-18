//
//  ContentView.swift
//  6
//
//  Created by 李玥霖 on 2025/10/17.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SwiftUIView()
                .tabItem {
                    Label("Recipe", systemImage: "book")
                }

            SolarTermListView()
                .tabItem {
                    Label("Season Food", systemImage: "leaf")
                }
                }
                }
    }


#Preview {
    ContentView()
}
