//
//  Prospect.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import Foundation
import SwiftData

@Model
class Prospect {
    var name: String
    var emailAddress: String
    var isContacted: Bool
    var dateAdded: Date = Date()  // This gives SwiftData a default to use during migration for existing records.
    
    init(name: String, emailAddress: String, isContacted: Bool = false) {
        self.name = name
        self.emailAddress = emailAddress
        self.isContacted = isContacted
        self.dateAdded = .now
    }
    
    static let example = Prospect(
        name: "Alice",
        emailAddress: "alice@example.com"
    )
}
