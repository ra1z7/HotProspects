//
//  ProspectsView.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import SwiftData
import SwiftUI

struct ProspectsView: View {
    enum FilterType {
        case none, contacted, uncontacted
    }

    let filter: FilterType

    @Environment(\.modelContext) var modelContext
    @Query(sort: \Prospect.name) var prospects: [Prospect]

    var navTitle: String {
        switch filter {
        case .none:
            return "Everyone"
        case .contacted:
            return "Contacted People"
        case .uncontacted:
            return "Uncontacted People"
        }
    }

    var body: some View {
        NavigationStack {
            List(prospects) { prospect in
                VStack(alignment: .leading) {
                    Text(prospect.name)
                        .font(.headline)
                    Text(prospect.emailAddress)
                        .foregroundStyle(.secondary)
                }
            }
                .navigationTitle(navTitle)
                .toolbar {
                    Button("Add Sample Prospect", systemImage: "qrcode.viewfinder") {
                        let samplerProspect = Prospect(
                            name: "Purnaman Rai",
                            emailAddress: "purnamaanrai7@gmail.com"
                        )
                        modelContext.insert(samplerProspect)
                    }
                }
        }
    }
    
    init(filter: FilterType) {
        self.filter = filter

        if filter != .none {
            let showContactedOnly = (filter == .contacted)

            _prospects = Query(
                filter: #Predicate { $0.isContacted == showContactedOnly },
                sort: \Prospect.name
            )
        }
    }
}

#Preview {
    ProspectsView(filter: .none)
        .modelContainer(for: Prospect.self)
}
