//
//  PDFKitView.swift
//  Assignment3
//
//  Created by Eezy Mongo on 2025-10-09.
//

import SwiftUI
import PDFKit

struct PDFKitView: View {
    let url: URL
    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            PDFKitRepresentedView(url: url)
                .navigationBarTitle("PDF Report", displayMode: .inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Dismiss") {
                            dismiss()
                        }
                    }
                }
        }
    }
}

struct PDFKitRepresentedView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.document = PDFDocument(url: url)
        pdfView.autoScales = true
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.usePageViewController(true, withViewOptions: nil)
        pdfView.backgroundColor = .systemBackground
        pdfView.isUserInteractionEnabled = true
        return pdfView
    }

    func updateUIView(_ uiView: PDFView, context: Context) {}
}
