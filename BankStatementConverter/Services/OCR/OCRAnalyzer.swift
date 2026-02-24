//
//  OCRAnalyzer.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Vision
import UIKit

struct OCRAnalyzer {

    static func recognizeLines(from image: Data) async throws -> [OCRLine] {
        let request = RecognizeDocumentsRequest()
        let observations = try await request.perform(on: image)

        guard let document = observations.first?.document else {
            throw AppError.noDocument
        }

        guard let imageSize = ImageUtils.imageSize(from: image) else {
            throw AppError.invalidImage
        }

        return document.text.lines.map { line in
            let rect = line.boundingRegion.boundingBox
            let imageRect = rect.toImageCoordinates(imageSize)

            return OCRLine(
                text: line.transcript.trimmingCharacters(in: .whitespaces),
                minX: imageRect.minX,
                maxX: imageRect.maxX,
                minY: imageRect.minY,
                maxY: imageRect.maxY,
                midY: imageRect.midY
            )
        }
    }
}
