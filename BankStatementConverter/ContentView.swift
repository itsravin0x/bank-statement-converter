//
//  ContentView.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-22.
//

import SwiftUI
import Vision

struct ContentView: View {
    var body: some View {
        TabView {
            // Scan / Import tab
            NavigationStack {
                ScanView()
            }
            .tabItem {
                Label("Scan", systemImage: "doc.text.viewfinder")
            }

            // History tab
            NavigationStack {
                HistoryView()
            }
            .tabItem {
                Label("History", systemImage: "clock.arrow.circlepath")
            }
        }
    }
}

#Preview {
    ContentView()
}
