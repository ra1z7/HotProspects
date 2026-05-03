//
//  DemoSPM.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 03/05/2026.
//

import SamplePackage
import SwiftUI

struct DemoSPM: View {
    // A range of numbers 1 through 60 (inclusive)
    let possibleNumbers = 1...60
    
    // Computed property: picks 7, sorts, stringifies, joins
    var results: String {
        let selected = possibleNumbers.random(7).sorted()       // [Int]
        let strings = selected.map { String($0) }               // [String]
        return strings.formatted() // Joins an array of strings into one human-readable string with commas and proper grammar
    }
    
    var body: some View {
        Text(results)
    }
}

#Preview {
    DemoSPM()
}
