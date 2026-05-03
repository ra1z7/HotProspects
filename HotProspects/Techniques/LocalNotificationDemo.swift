//
//  LocalNotificationDemo.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 03/05/2026.
//

import SwiftUI
import UserNotifications

struct LocalNotificationDemo: View {
    var body: some View {
        NavigationStack {
            VStack {
                Button("Request Permission") {
                    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { sucess, error in
                        if sucess {
                            print("All Set!")
                        } else if let error {
                            print(error.localizedDescription)
                        }
                    }
                }
                .tint(.green)
                
                Button("Schedule Notification") {
                    let content = UNMutableNotificationContent()
                    content.title = "Hello, World!"
                    content.body = "This is a test notification."
                    content.sound = .default
                    
                    // show this notification five seconds from now
                    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
                    
                    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                    
                    // add our notification request
                    UNUserNotificationCenter.current().add(request)
                }
                .tint(.blue)
            }
            .buttonStyle(.bordered)
            .navigationTitle("Local Notification")
        }
    }
}

#Preview {
    LocalNotificationDemo()
}
