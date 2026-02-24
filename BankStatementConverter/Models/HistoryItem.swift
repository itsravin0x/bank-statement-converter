//
//  HistoryItem.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-28.
//

import Foundation

struct HistoryItem: Identifiable {
    let id = UUID()
    let url: URL
    let date: Date
}
