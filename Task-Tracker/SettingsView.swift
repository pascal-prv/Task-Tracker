//
//  SettingsView.swift
//  Task-Tracker
//
//  Created by Pascal Fischer on 22.04.26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("groupByDate") private var groupByDate: Bool = true
    @AppStorage("defaultFilter") private var defaultFilterRaw: String = "open" // matches TaskFilter.open.rawValue
    @AppStorage("defaultPriority") private var defaultPriority: Int = 1

    private let filterOptions: [(raw: String, title: String, systemImage: String)] = [
        ("all", "Alle", "line.3.horizontal.circle"),
        ("open", "Offen", "circle.dotted"),
        ("done", "Erledigt", "checkmark.circle")
    ]

    var body: some View {
        NavigationStack {
            Form {
                Section("Anzeige") {
                    Toggle("Nach Datum gruppieren", isOn: $groupByDate)
                    Picker("Standardfilter", selection: $defaultFilterRaw) {
                        ForEach(filterOptions, id: \.raw) { option in
                            Label(option.title, systemImage: option.systemImage).tag(option.raw)
                        }
                    }
                }
                Section("Erstellung") {
                    Picker("Standardpriorität", selection: $defaultPriority) {
                        Text("Niedrig").tag(0)
                        Text("Mittel").tag(1)
                        Text("Hoch").tag(2)
                    }
                    .pickerStyle(.segmented)
                }
                Section(footer: Text("Änderungen wirken sofort.")) {
                    EmptyView()
                }
            }
            .navigationTitle("Einstellungen")
        }
    }
}

#Preview {
    SettingsView()
}
