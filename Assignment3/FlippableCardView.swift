//
//  FlippableCardView.swift
//  Assignment3
//
//  Created by Eezy Mongo on 2025-10-03.
//


import SwiftUI
import UIKit

struct FlippableCardView: View {
    @ObservedObject var viewModel: PlacesViewModel
    var place: Place

    @State private var rotation = 0.0
    @State private var showingImagePicker = false
    @State private var imagePickerSource: UIImagePickerController.SourceType = .photoLibrary
    @State private var isFlipped = false

    var body: some View {
        ZStack {
            // FRONT SIDE
            if !isFlipped {
                VStack {
                    // Show saved image or placeholder
                    if let path = place.imagePath,
                       let uiImage = UIImage(contentsOfFile: path) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                    } else {
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)
                            .foregroundColor(.gray)
                            .opacity(0.5)
                            .padding()
                    }

                    HStack(spacing: 16) {
                        Button(action: {
                            imagePickerSource = .photoLibrary
                            showingImagePicker = true
                        }) {
                            Text("Select Photo")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue.opacity(0.7))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }

                        Button(action: {
                            imagePickerSource = .camera
                            showingImagePicker = true
                        }) {
                            Text("Take Photo")
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.green.opacity(0.7))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.white)
                .cornerRadius(15)
                .shadow(radius: 5)
                .onTapGesture {
                    flipCard()
                }

            // BACK SIDE
            } else {
                VStack {
                    Text(place.name)
                        .font(.title)
                        .bold()
                    Text(place.location)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text(place.description)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(white: 0.95))
                .cornerRadius(15)
                .shadow(radius: 5)
                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                .onTapGesture {
                    flipCard()
                }
            }
        }
        .rotation3DEffect(
            Angle(degrees: rotation),
            axis: (x: 0, y: 1, z: 0),
            perspective: 0.6
        )
        .sheet(isPresented: $showingImagePicker) {
            ImagePicker(sourceType: imagePickerSource) { image in
                if let image = image {
                    viewModel.updateImage(for: place.id, image: image)
                }
            }
        }
        .frame(height: 350)
        .padding()
    }

    private func flipCard() {
        withAnimation(.easeInOut(duration: 0.6)) {
            rotation += 180
            isFlipped.toggle()
        }
    }
}
