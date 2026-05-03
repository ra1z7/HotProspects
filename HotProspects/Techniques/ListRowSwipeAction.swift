//
//  ListRowSwipeAction.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 03/05/2026.
//

import SwiftUI

struct ListRowSwipeAction: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Purnaman Rai")
                    .swipeActions(edge: .leading) {
                        Button("Pin", systemImage: "pin")
                        {
                            print("Pinning User...")
                        }
                        .tint(.blue)
                    }
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            print("Deleting User...")
                        }
                    }
            }
            .navigationTitle("Users")
        }
    }
}

#Preview {
    ListRowSwipeAction()
}
