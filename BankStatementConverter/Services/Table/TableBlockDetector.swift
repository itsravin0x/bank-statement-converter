//
//  TableBlockDetector.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct TableBlockDetector {

    static func splitIntoBlocks(_ rows: [[OCRLine]]) -> [[[OCRLine]]] {
        var blocks: [[[OCRLine]]] = []
        var currentBlock: [[OCRLine]] = []
        let minRows = 2

        for row in rows {
            debugPrintRow(row, label: "")
            if looksLikeTableRow(row) {
                currentBlock.append(row)
            } else if isContinuationRow(row), !currentBlock.isEmpty {
                currentBlock[currentBlock.count - 1]
                    .append(contentsOf: row)
            }
//          else if isTextContinuationRow(row), !currentBlock.isEmpty {
//              currentBlock[currentBlock.count - 1].append(contentsOf: row)
//          }
            else {
                if !currentBlock.isEmpty {
                    blocks.append(currentBlock)
                    currentBlock = []
                }
            }
        }

        if !currentBlock.isEmpty {
            blocks.append(currentBlock)
        }

        return blocks.filter { $0.count >= minRows }
    }

    private static func looksLikeTableRow(_ row: [OCRLine]) -> Bool {
        let xs = row.map { $0.minX }

        let unique = Set(
            xs.compactMap { x in
                xs.first { abs($0 - x) < 20 }
            }
        )

        return unique.count >= 2
    }

    static func isContinuationRow(_ row: [OCRLine]) -> Bool {
        row.count == 1 &&
        row[0].text.range(
            of: #"^-?\d+(\.\d+)?$"#,
            options: .regularExpression
        ) != nil
    }
    
    private static func isTextContinuationRow(_ row: [OCRLine]) -> Bool {
        guard row.count == 1 else { return false }

        let text = row[0].text

        // No date at start, mostly letters
        let startsWithDate = text.range(of: #"^\d{2}/\d{2}"#, options: .regularExpression) != nil
        return !startsWithDate && text.count > 3
    }
    
    private static func debugPrintRow(
        _ row: [OCRLine],
        label: String = ""
    ) {
        print("\n--- \(label) ---")
        print("Row count:", row.count)

        for (i, line) in row.enumerated() {
            print("""
            [\(i)]
              text: "\(line.text)"
              minX: \(Int(line.minX))
              maxX: \(Int(line.maxX))
            """)
        }
    }
}
