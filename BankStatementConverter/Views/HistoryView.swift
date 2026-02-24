//
//  HistoryView.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-29.
//

import SwiftUI
import QuickLook

struct HistoryView: View {

    @State private var history: [HistoryItem] = []
    @State private var selectedURL: URL?

    var body: some View {
        List(history) { item in
            
            Button {
                selectedURL = item.url
            } label: {
                VStack(alignment: .leading) {
                    Text(item.url.lastPathComponent)
                        .font(.headline)

                    Text(item.date.formatted())
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .quickLookPreview($selectedURL)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("History")
                    .font(.title2)
                    .fontWeight(.semibold)
            }
        }
        .onAppear {
            history = CSVStorage.loadHistory()
        }
    }
}

#Preview {
    HistoryView()
}
