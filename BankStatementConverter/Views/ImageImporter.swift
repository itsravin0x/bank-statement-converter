//
//  ImageImporter.swift
//  SampleApp
//
//  Created by Santhush Rathnayake on 2026-01-22.
//

import SwiftUI
import UniformTypeIdentifiers

struct ImageImporter: View {
    @State private var showFileImporter = false
    var handlePickedImage: (URL) -> Void
    
    var body: some View {
        Button {
            showFileImporter = true
        } label: {
            Label("Choose PDFs to combine", systemImage: "doc.circle")
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 32)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.blue)
                )
        }
        .fileImporter(
            isPresented: $showFileImporter,
            allowedContentTypes: [.image],
            allowsMultipleSelection: false
        ){ result in
            switch result {
                
            case .success(let files):
                files.forEach { file in
                    // gain access to the directory
                    let gotAccess = file.startAccessingSecurityScopedResource()
                    if !gotAccess {
                        print("did not get access")
                        return
                    }
                    // access the directory URL
                    // (read templates in the directory, make a bookmark, etc.)
                    handlePickedImage(file)
                    //release access
                    file.stopAccessingSecurityScopedResource()
                    
                }
                
            case .failure(let error):
                //handle error
                print(error)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 240)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray.opacity(0.12))
        )
    }
}

#Preview {
    ImageImporter { _ in
            // Preview stub — no-op
        }
}
