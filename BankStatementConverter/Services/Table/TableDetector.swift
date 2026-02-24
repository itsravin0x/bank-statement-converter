//
//  TableDetector.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct TableDetector {
    
    static func isTableRegion(
        _ rows: [[OCRLine]],
        minColumns: Int = 2,
        minRows: Int = 2
    ) -> Bool {
        
        let xClusters = OCRGeometry.clusterXPositions(rows)

        let tableLikeRows = rows.filter { row in
            let uniqueColumns = Set(
                row.map { line in
                    xClusters.first { abs($0 - line.minX) < 20 }
                }
            ).count

            return uniqueColumns >= minColumns
        }

        return tableLikeRows.count >= minRows
        
    }
    
}
