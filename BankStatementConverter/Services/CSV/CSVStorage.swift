//
//  CSVStorage.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-31.
//

import Foundation

struct CSVStorage {

    static func directory() -> URL {
        let folder = URL.documentsDirectory
            .appendingPathComponent("SampleApp/CSV", isDirectory: true)

        if !FileManager.default.fileExists(atPath: folder.path()) {
            try? FileManager.default.createDirectory(
                at: folder,
                withIntermediateDirectories: true
            )
        }

        return folder
    }

    static func save(_ csv: String, filename: String) throws -> URL {
        let fileURL = directory().appendingPathComponent(filename)
        try csv.write(to: fileURL, atomically: true, encoding: .utf8)
        return fileURL
    }

    static func loadHistory() -> [HistoryItem] {
        let files = (try? FileManager.default.contentsOfDirectory(
            at: directory(),
            includingPropertiesForKeys: [.contentModificationDateKey],
            options: [.skipsHiddenFiles]
        )) ?? []

        return files
            .filter { $0.pathExtension == "csv" }
            .compactMap { url in
                let date = (try? url.resourceValues(
                    forKeys: [.contentModificationDateKey]
                ).contentModificationDate) ?? Date()
                return HistoryItem(url: url, date: date)
            }
            .sorted { $0.date > $1.date }
    }

    static func makeFilename(suffix: String? = nil) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH.mm.ss"

        let timestamp = formatter.string(from: Date())

        if let suffix, !suffix.isEmpty {
            return "Bank Statement \(timestamp) \(suffix).csv"
        } else {
            return "Bank Statement \(timestamp).csv"
        }
    }
}
