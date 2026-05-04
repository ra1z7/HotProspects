//
//  ProspectsView.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import SwiftUI

struct ProspectsView: View {
    enum FilterType {
        case none, contacted, uncontacted
    }

    let filter: FilterType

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
            Text("Hello, World!")
                .navigationTitle(navTitle)
        }
    }

    init(filter: FilterType = .none) {
        self.filter = filter
    }
}

#Preview {
    ProspectsView()
}
