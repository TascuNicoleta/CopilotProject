//
//  ContentView.swift
//  CopilotProject
//
//  Created by tascu nicoleta on 04.12.2025.
//

import SwiftUI

struct ContentView: View {
    private let monkeys = Monkey.sampleData

    var body: some View {
        NavigationStack {
            List(monkeys) { monkey in
                NavigationLink(value: monkey) {
                    HStack {
                        Image(systemName: "leaf.arrow.circlepath")
                            .imageScale(.large)
                            .foregroundStyle(.green)
                        VStack(alignment: .leading) {
                            Text(monkey.name)
                                .font(.headline)
                            Text(monkey.species)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationDestination(for: Monkey.self) { monkey in
                MonkeyDetailView(monkey: monkey)
            }
            .navigationTitle("Monkeys")
        }
    }
}

#Preview {
    ContentView()
}
