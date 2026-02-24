//
//  ImageUtils.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation
import ImageIO

struct ImageUtils {
    
    static func imageSize(from imageData: Data) -> CGSize? {
        guard
            let source = CGImageSourceCreateWithData(imageData as CFData, nil),
            let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
            let width = properties[kCGImagePropertyPixelWidth] as? CGFloat,
            let height = properties[kCGImagePropertyPixelHeight] as? CGFloat
        else {
            return nil
        }

        return CGSize(width: width, height: height)
    }
    
}
