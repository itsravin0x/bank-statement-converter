//
//  CSVBuilder.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct CSVBuilder {

    static func makeCSV(from rows: [[String]]) -> String {
        rows.map { row in
            row.map { cell in
                let escaped = cell.replacingOccurrences(of: "\"", with: "\"\"")
                return "\"\(escaped)\""
            }
            .joined(separator: ",")
        }
        .joined(separator: "\n")
    }
}
