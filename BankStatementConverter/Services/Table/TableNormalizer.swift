//
//  TableNormalizer.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct TableNormalizer {

    static func buildTables(from lines: [OCRLine]) -> [[[String]]] {

        let rows = OCRGeometry.groupIntoRows(lines)
            .map { $0.sorted { $0.minX < $1.minX } }

        OCRDebug.printRows(rows)

        let blocks = TableBlockDetector.splitIntoBlocks(rows)

        var tables: [[[String]]] = []

        for (i, block) in blocks.enumerated() {

            print("\n===== TABLE BLOCK \(i) =====")
            OCRDebug.printRows(block)

            let tableRows = block.filter { row in
                let xs = row.map { $0.minX }
                let unique = Set(xs.map { x in
                    xs.first { abs($0 - x) < 20 }
                })
                return unique.count >= 2
            }

            let anchors = OCRGeometry.clusterXPositions(tableRows).sorted()

            OCRDebug.printXClusters(anchors)
            OCRDebug.printRowWithX(tableRows, clusters: anchors)

            let table = tableRows.map { row in
                var cells = Array(repeating: "", count: anchors.count)

                for line in row {
                    if let col = OCRGeometry.columnIndex(for: line, anchors: anchors) {
                        cells[col] = line.text
                    }
                }

                return cells
            }

            tables.append(table)
        }

        return tables
    }
}






// V1
//static func buildTable(from lines: [OCRLine]) -> [[String]] {
//
//    let rows = OCRGeometry.groupIntoRows(lines)
//        .map { $0.sorted { $0.minX < $1.minX } }
//    
//    //DEL
//    OCRDebug.printRows(rows)
//    //END DEL
//
//    let tableRows = rows.filter { row in
//        let xs = row.map { $0.minX }
//        let unique = Set(xs.map { x in
//            xs.first { abs($0 - x) < 20 }
//        })
//        return unique.count >= 2
//    }
//
//    let anchors = OCRGeometry.clusterXPositions(tableRows).sorted()
//    
//    //DEL
//    print("\n===== TABLE ROWS (after filtering) =====")
//    for (i, row) in tableRows.enumerated() {
//        print("Row \(i):", row.map(\.text))
//    }
//    //END DEL
//    
//    //DEL
//    OCRDebug.printXClusters(anchors)
//    OCRDebug.printRowWithX(tableRows, clusters: anchors)
//    //END DEL
//
//    return tableRows.map { row in
//        var cells = Array(repeating: "", count: anchors.count)
//
//        for line in row {
//            if let col = OCRGeometry.columnIndex(for: line, anchors: anchors) {
//                cells[col] = line.text
//            }
//        }
//
//        return cells
//    }
//}
//
