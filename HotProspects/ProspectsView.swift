//
//  ProspectsView.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 04/05/2026.
//

import AVFoundation
import CodeScanner
import SwiftData
import SwiftUI
import UserNotifications

struct ProspectsView: View {
    enum FilterType {
        case none, contacted, uncontacted
    }
    
    enum SortOrder {
        case name, recent
    }
    
    let filter: FilterType
    
    @Environment(\.modelContext) var modelContext
    @Query var prospects: [Prospect]
    
    @State private var isShowingScanner = false
    @State private var selectedProspects = Set<Prospect>()
    @State private var sortOrder: SortOrder = .name
    
    var sortedProspects: [Prospect] {
        switch sortOrder {
        case .name:
            prospects.sorted { $0.name < $1.name }
        case .recent:
            prospects.sorted { $0.dateAdded > $1.dateAdded }
        }
    }
    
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
            List(sortedProspects, selection: $selectedProspects) { prospect in
                NavigationLink {
                    ProspectEditView(prospect: prospect)
                } label: {
                    HStack(spacing: 16) {
                        if filter == .none {  // Show only in Everyone tab
                            let iconName = prospect.isContacted ? "person.crop.circle.badge.checkmark" : "person.crop.circle.badge.xmark"
                            let iconColor = prospect.isContacted ? Color.green : Color.gray
                            
                            Image(systemName: iconName)
                                .font(.title)
                                .foregroundStyle(iconColor)
                            // Animate when marked
                                .contentTransition(.symbolEffect)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(prospect.name)
                                .font(.headline)
                            Text(prospect.emailAddress)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .swipeActions {
                    // Make sure and add this first in the list of buttons, so that it automatically gets the "swipe fully to activate" functionality
                    Button("Delete", systemImage: "trash", role: .destructive) {
                        withAnimation {
                            modelContext.delete(prospect)
                        }
                    }  // When used by itself, the regular swipe to delete action uses the word "Delete" rather than a trash icon, but when used alongside other swipe actions Apple prefers to add the icon to avoid mixing icons and words.
                    
                    if prospect.isContacted {
                        Button("Mark Uncontacted", systemImage: "person.crop.circle.badge.xmark") {
                            Task {
                                try? await Task.sleep(for: .milliseconds(500))
                                prospect.isContacted = false
                            }
                        }
                        .tint(.blue)
                    } else {
                        Button("Mark Contacted", systemImage: "person.crop.circle.badge.checkmark") {
                            Task {
                                try? await Task.sleep(for: .milliseconds(500))
                                prospect.isContacted = true
                            }
                        }
                        .tint(.green)
                        
                        Button("Remind Me", systemImage: "bell") {
                            addNotification(for: prospect)
                        }
                        .tint(.orange)
                    }
                }
                .tag(prospect)  // To help SwiftUI understand that each row in our List corresponds to a single prospect. The tag must be applied to the top-level row view (the NavigationLink itself) so the list can associate each row with its identifier.
            }
            .navigationTitle(navTitle)
            .onAppear {
                // Tapping a NavigationLink inside a List(selection:) unintentionally adds that row to the selection set. Clearing it on appear fixes the unintentional selection that would otherwise show "Delete Selected" after navigating back.
                selectedProspects.removeAll()
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                }
                
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Picker("Sort By", selection: $sortOrder) {
                            Text("Name").tag(SortOrder.name)
                            Text("Recent").tag(SortOrder.recent)
                        }
                    } label: {
                        Label("Sort", systemImage: "arrow.up.arrow.down")
                    }
                    
                    Button("Scan QR Code", systemImage: "qrcode.viewfinder") {
                        isShowingScanner = true
                    }
                    
                    Button("Add Sample", systemImage: "person.crop.circle.badge.questionmark") {
                        let sampleData = generateSampleData()
                        let details = sampleData.components(separatedBy: "\n")
                        
                        let newProspect = Prospect(
                            name: details[0],
                            emailAddress: details[1]
                        )
                        
                        modelContext.insert(newProspect)
                    }
                }
                
                if !selectedProspects.isEmpty {
                    ToolbarItem(placement: .bottomBar) {
                        Button("Delete Selected", action: deleteMultiple)
                    }
                }
            }
            .sheet(isPresented: $isShowingScanner) {
                let sampleData = generateSampleData()
                
                CodeScannerView(
                    codeTypes: [.qr],
                    simulatedData: sampleData,
                    completion: handleScan
                )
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
    
    func addNotification(for prospect: Prospect) {
        let center = UNUserNotificationCenter.current()
        
        let addRequest = {
            let content = UNMutableNotificationContent()
            content.title = "Contact \(prospect.name)"
            content.body = prospect.emailAddress
            content.sound = .default
            
            // var dateComponents = DateComponents()
            // dateComponents.hour = 9
            // let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: false)
            
            let trigger = UNTimeIntervalNotificationTrigger(
                timeInterval: 5,
                repeats: false
            )
            
            let request = UNNotificationRequest(
                identifier: UUID().uuidString,
                content: content,
                trigger: trigger
            )
            
            center.add(request)
        }
        
        center.getNotificationSettings { settings in
            if settings.authorizationStatus == .authorized {
                addRequest()
            } else {
                center.requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
                    if success {
                        addRequest()
                    } else if let error {
                        print(error.localizedDescription)
                    }
                }
            }
        }
    }
    
    func handleScan(result: Result<ScanResult, ScanError>) {
        isShowingScanner = false
        
        switch result {
        case .success(let result):
            let details = result.string.components(separatedBy: "\n")
            guard details.count == 2 else { return }
            
            let newProspect = Prospect(
                name: details[0],
                emailAddress: details[1]
            )
            
            modelContext.insert(newProspect)
        case .failure(let error):
            print("Scanning failed: \(error.localizedDescription)")
        }
    }

    func deleteMultiple() {
        for prospect in selectedProspects {
            modelContext.delete(prospect)
        }
    }

    func generateSampleData() -> String {
        let names = ["Alex", "Jamie", "Taylor", "Morgan"]
        let surnames = ["Smith", "Johnson", "Brown", "Davis"]

        let randomName = names.randomElement()!
        let randomSurname = surnames.randomElement()!

        let uniqueName = "\(randomName) \(randomSurname)"
        let uniqueEmailAddress =
            "\(randomName.lowercased())\(randomSurname.lowercased())\(Int.random(in: 1...999))@gmail.com"

        return "\(uniqueName)\n\(uniqueEmailAddress)"
    }
}

#Preview {
    ProspectsView(filter: .none)
        .modelContainer(for: Prospect.self)
}
