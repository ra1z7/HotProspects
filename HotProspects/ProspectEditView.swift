//
//  ProspectEditView.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 09/05/2026.
//

import SwiftUI

struct ProspectEditView: View {
    @Bindable var prospect: Prospect
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Name", text: $prospect.name)
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)
                    
                    TextField("Email Address", text: $prospect.emailAddress)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                }
                
                Section("Status") {
                    Toggle("Contacted", isOn: $prospect.isContacted)
                }
            }
            .navigationTitle("Edit Prospect")
            .toolbar {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    ProspectEditView(prospect: Prospect.example)
}
