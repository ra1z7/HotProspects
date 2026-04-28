//
//  ResultType.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 28/04/2026.
//

import SwiftUI

struct ResultType: View {
    @State private var output = ""

    var body: some View {
        Text(output)
            .task {  // launches async work tied to the view's lifetime. Fire-and-forget: no reference, no result.
                await fetchReadings()
            }
    }

    func fetchReadings() async {
        /*
        do {
            let url = URL(string: "https://hws.dev/readings.json")!
            let (data, _) = try await URLSession.shared.data(from: url)
            let readings = try JSONDecoder().decode([Double].self, from: data)
            self.output = "Found \(readings.count) readings"
        } catch {
            print("Download Error")
        }
        // This plain do/catch version works fine, but you're forced to handle the error right then, in the same function. Result lets you separate the doing from the handling — store the outcome, pass it around, and open it later.
         */

        let fetchTask = Task {  // Here we're doing two things at once:
            // 1. Starting the async work immediately (it begins running in the background right away)
            // 2. Keeping a reference to that running work in fetchTask
            let url = URL(string: "https://hws.dev/readings.json")!
            let (data, _) = try await URLSession.shared.data(from: url)
            let readings = try JSONDecoder().decode([Double].self, from: data)
            return "Found \(readings.count) readings"  // Result<String, Error>
        }
        // When you assign a Task to a variable, that task's eventual outcome — success string or thrown error — gets wrapped into a Result<String, Error> automatically.

        // You retrieve it like (checking the result later):
        let result = await fetchTask.result  // Notice there's no try here, because the error is contained inside the result, not thrown at you.
        // We can also cancel it by: fetchTask.cancel()
        // Now we can pass this result somewhere else and handle there

        // Two ways to open a Result.
        // Method 1
        do {
            output = try result.get()
        } catch {
            output = "Error: \(error.localizedDescription)"
        }

        // Method 2
        switch result {
        case .success(let str):
            output = str
        case .failure(let error):
            output = "Error: \(error.localizedDescription)"
        }

        // Why this matters for real apps: three powers unlocked — passing the task object around, handling errors somewhere else (separation of concerns), and cancellation via fetchTask.cancel().
    }
}

#Preview {
    ResultType()
}
