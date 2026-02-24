//
//  ScanView.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-29.
//

import SwiftUI

import SwiftUI

struct ScanView: View {
    var body: some View {
        ScrollView {
            
            VStack(alignment: .leading, spacing: 28) {
                // Header
                VStack(alignment: .leading, spacing: 8) {
                    Text("BANK STATEMENT CONVERTER")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)

                    Text("The world’s most trusted bank statement converter")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)

                    Text(
                        "Easily convert bank statements into clean CSV files.")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                }
                
                ImageImporter { imageURL in
                    Task {
                        do {
                            let imageData = try Data(contentsOf: imageURL)
                            let csvURL = try await DocumentAnalyzer.analyzeImage(imageData)

                            print("CSV saved at:", csvURL)

                        }
                        catch {
                            print("Failed to analyze image:", error)
                        }
                    }
                }


                // Trust indicators
                HStack(alignment: .top, spacing: 24) {
                    FeatureBadge(
                        icon: "lock.shield",
                        title: "Secure",
                        subtitle: "Processed on device"
                    )
                    FeatureBadge(
                        icon: "building.columns",
                        title: "Institutional",
                        subtitle: "Built for banks"
                    )
                    FeatureBadge(
                        icon: "target",
                        title: "Accurate",
                        subtitle: "High precision tables"
                    )
                }
                .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}


struct FeatureBadge: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(.accentColor)

            Text(title)
                .font(.headline)

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}



#Preview {
    ScanView()
}
