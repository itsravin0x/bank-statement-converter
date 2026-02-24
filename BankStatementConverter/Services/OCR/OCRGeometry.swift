//
//  OCRGeometry.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct OCRGeometry {
    
    static func groupIntoRows(
        _ lines: [OCRLine],
        yTolerance: CGFloat = 8
    ) -> [[OCRLine]] {
        
        var sortedLines = lines.sorted { $0.midY > $1.midY }
        var rows: [[OCRLine]] = []

        for line in sortedLines {
            guard let lastRow = rows.last else {
                rows.append([line])
                continue
            }

            if abs(lastRow[0].midY - line.midY) <= yTolerance {
                rows[rows.count - 1].append(line)
            } else {
                rows.append([line])
            }
        }

        return rows
    }
    
    static func clusterXPositions(
        _ rows: [[OCRLine]],
        tolerance: CGFloat = 20
    ) -> [CGFloat] {

        let xs = rows.flatMap { $0.map { $0.minX } }.sorted()
        var clusters: [CGFloat] = []

        for x in xs {
            if let last = clusters.last, abs(last - x) <= tolerance {
                continue
            }
            clusters.append(x)
        }
        
        return clusters
    }
    
    static func columnIndex(for line: OCRLine, anchors: [CGFloat], tolerance: CGFloat = 25) -> Int? {
        for (index, anchor) in anchors.enumerated() {
            if abs(line.minX - anchor) <= tolerance {
                return index
            }
        }
        return nil
    }
}

struct OCRDebug {

    static func printRows(_ rows: [[OCRLine]]) {
        print("\n===== ROW GROUPS =====")
        for (i, row) in rows.enumerated() {
            let texts = row.map { $0.text }
            let y = row.first?.midY ?? 0
            print("Row \(i) | midY: \(String(format: "%.2f", y)) | \(texts)")
        }
    }

    static func printXClusters(_ clusters: [CGFloat]) {
        print("\n===== X CLUSTERS =====")
        for (i, x) in clusters.enumerated() {
            print("Column \(i) | x: \(String(format: "%.2f", x))")
        }
    }

    static func printRowWithX(_ rows: [[OCRLine]], clusters: [CGFloat]) {
        print("\n===== ROW → COLUMN MAP =====")

        for (r, row) in rows.enumerated() {
            print("Row \(r):")
            for line in row {
                let col = clusters.firstIndex {
                    abs($0 - line.minX) < 20
                } ?? -1

                print(
                    "  [col \(col)] x:\(String(format: "%.1f", line.minX)) | \(line.text)"
                )
            }
        }
    }
}
