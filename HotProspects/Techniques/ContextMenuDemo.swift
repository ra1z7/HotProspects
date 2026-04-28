//
//  ContextMenuDemo.swift
//  HotProspects
//
//  Created by Purnaman Rai (College) on 28/04/2026.
//

import SwiftUI

struct ContextMenuDemo: View {
    @State private var backgroundColor = Color.red

    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()

            VStack {
                Text("Change Color")
                    .foregroundStyle(.white)
                    .fontWeight(.bold)
                    .padding()
                    .contextMenu {  // 1. This tells SwiftUI: "If the user long-presses this specific text, show them a menu."
                        // 2. Apple is quite strict about how these look to ensure a consistent experience across the iPhone. You cannot manually set a button to be purple or orange using .foregroundStyle().
                        Button(
                            "Red",
                            systemImage: "checkmark.circle.fill",
                            role: .destructive
                        ) {  // 3. Using role: .destructive is the only way to get red text, signaling to the user that the action is permanent or serious.
                            backgroundColor = .red
                        }

                        Button("Blue") {
                            backgroundColor = .blue
                        }

                        Button("Green") {
                            backgroundColor = .green
                        }
                    }

                Text("Tap and hold to change color")
                    .font(.footnote)
                    .foregroundStyle(.white.secondary)
            }
        }

        // TIPS
        //   1. If you’re going to use them, use them in lots of places – it can be frustrating to press and hold on something only to find nothing happens.
        //   2. Keep your list of options as short as you can – aim for three or less.
        //   3. Don’t repeat options the user can already see elsewhere in your UI.
        //   4. Remember, context menus are by their nature hidden, so please think twice before hiding important actions in a context menu.
    }
}

#Preview {
    ContextMenuDemo()
}
