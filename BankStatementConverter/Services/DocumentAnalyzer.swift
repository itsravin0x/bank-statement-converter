//
//  DocumentAnalyzer.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-22.
//

import Foundation
import Vision
import UIKit
import ImageIO

struct DocumentAnalyzer {
    
    static func analyzeImage(_ image: Data) async throws -> [URL] {

        let lines = try await OCRAnalyzer.recognizeLines(from: image)

        let rows = OCRGeometry.groupIntoRows(lines)

        guard TableDetector.isTableRegion(rows) else {
            throw AppError.noTable
        }

        let tables = TableNormalizer.buildTables(from: lines)

        var savedURLs: [URL] = []

        for (index, table) in tables.enumerated() {

            // (Optional but recommended)
//            let normalized = HeaderNormalizer.normalize(table)

            let csv = CSVBuilder.makeCSV(from: table)

            let filename = CSVStorage.makeFilename(
                suffix: "Table-\(index + 1)"
            )

            let url = try CSVStorage.save(csv, filename: filename)
            savedURLs.append(url)
        }

        return savedURLs
    }

    
}
