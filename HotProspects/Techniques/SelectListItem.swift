//
//  SelectListItem.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 27/04/2026.
//

import SwiftUI

struct SelectListItem: View {
    @State private var selectedUser: String?

    let users = ["Tohru", "Yuki", "Kyo", "Momiji"]

    var body: some View {
        NavigationStack {
            VStack {
                List(users, id: \.self, selection: $selectedUser) { user in
                    Text(user)
                }

                if let selectedUser {
                    Text("You selected \(selectedUser)")
                        .padding()
                    Button("Clear Selection", role: .destructive) {
                        self.selectedUser = nil
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .navigationTitle("Users")
        }
    }
}

#Preview {
    SelectListItem()
}
