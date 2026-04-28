//
//  TabViewDemo.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 28/04/2026.
//

import SwiftUI

/*
// SIMPLE VERSION

struct TabViewDemo: View {
    var body: some View {
        TabView {  // This is a container view. It tells SwiftUI, "Everything inside here should be treated as a separate screen that the user can switch between."
            Text("Tab 1")
                .tabItem {
                    Label("One", systemImage: "star")
                }
            Text("Tab 2")
                .tabItem {
                    Label("Two", systemImage: "circle")
                }
            Text("Tab 3")
                .tabItem {
                    Label("Three", systemImage: "square")
                }

            // To give each tab a visual identity, we use a modifier called .tabItem(). Inside that modifier, we usually provide a Label
        }
    }
}
*/

// PROGRAMMATIC SELECTION
struct TabViewDemo: View {
    @State private var selectedTab = "One"

    var body: some View {
        TabView(selection: $selectedTab) {  // This is a two-way binding: if the user taps a tab, SwiftUI updates (writes) the variable. If we change the variable in code, SwiftUI (reads) switches the tab.
            NavigationStack {
                Button("Show Tab 2") {
                    selectedTab = "Two"
                }
                .navigationTitle("Tab One")
            }
            .tabItem {
                Label("One", systemImage: "star")
            }
            .tag("One")  // This links this tab to the value "One"

            NavigationStack {
                Text("Tab 2")
                    .navigationTitle("Tab Two")
            }
            .tabItem {
                Label("Two", systemImage: "circle")
            }
            .tag("Two")
        }
    }
}

#Preview {
    TabViewDemo()
}
