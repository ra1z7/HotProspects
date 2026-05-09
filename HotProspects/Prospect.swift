//
//  Prospect.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import SwiftData

@Model
class Prospect {
    var name: String
    var emailAddress: String
    var isContacted: Bool

    init(name: String, emailAddress: String, isContacted: Bool = false) {
        self.name = name
        self.emailAddress = emailAddress
        self.isContacted = isContacted
    }
    
    static let example = Prospect(name: "Alice", emailAddress: "alice@example.com")
}
