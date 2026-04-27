//
//  SelectMultipleListItems.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 27/04/2026.
//

import SwiftUI

struct SelectMultipleListItems: View {
    @State private var selectedUsers = Set<String>()  // When you tell a List to use a Set for its selection, SwiftUI recognizes this and automatically switches its internal logic from "Single Choice Mode" to "Multiple Choice Mode."

    let users = ["Tohru", "Yuki", "Kyo", "Momiji"]

    var body: some View {
        NavigationStack {
            VStack {
                List(users, id: \.self, selection: $selectedUsers) { user in
                    Text(user)
                }

                if !selectedUsers.isEmpty {
                    VStack(spacing: 10) {
                        Text("You selected: \(selectedUsers.formatted())")
                            .padding()

                        Button("Clear Selection", role: .destructive) {
                            selectedUsers.removeAll()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Users")
            .toolbar {
                EditButton()
            }
        }
    }
}

#Preview {
    SelectMultipleListItems()
}
