//
//  DestinationComponents.swift
//  WisataID
//
//  Created by ais on 28/11/26.
//

import SwiftUI

struct DestinationStateView: View {
    let image: String
    let title: String
    let description: String
    var buttonTitle: String?
    var action: (() -> Void)?
    var isLoading: Bool = false

    var body: some View {
        VStack(spacing: 16) {
            if isLoading {
                ProgressView()
                    .tint(.darkGreen)
                    .scaleEffect(1.3)
                    .padding(20)
                    .background(Color.lightGreen, in: Circle())
            } else {
                Image(systemName: image)
                    .font(.system(size: 32))
                    .foregroundStyle(.darkGreen)
                    .padding(20)
                    .background(Color.lightGreen, in: Circle())
            }

            Text(title)
                .font(.title3)
                .fontWeight(.semibold)

            Text(description)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            if let buttonTitle, let action {
                Button(buttonTitle, action: action)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.darkGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

struct DestinationImage: View {
    let image: String
    let hasTimedOut: Bool
    let onTimeout: () -> Void

    var body: some View {
        Group {
            if let imageURL = URL(string: image) {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()

                    case .failure:
                        ImagePlaceholder()

                    case .empty:
                        if hasTimedOut {
                            ImagePlaceholder()
                        } else {
                            ZStack {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(.mediumGreen)

                                ProgressView()
                            }
                            .task(id: image) {
                                do {
                                    try await Task.sleep(for: .seconds(10))
                                    onTimeout()
                                } catch {
                                    return
                                }
                            }
                        }

                    @unknown default:
                        ImagePlaceholder()
                    }
                }
            } else {
                ImagePlaceholder()
            }
        }
        .frame(width: 100, height: 100)
        .clipShape(RoundedRectangle(cornerRadius: 6))
        .overlay {
            RoundedRectangle(cornerRadius: 6)
                .stroke(Color.darkGreen, lineWidth: 1)
        }
    }
}

struct ImagePlaceholder: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .fill(.mediumGreen)
            .frame(width: 100, height: 100)
            .overlay {
                Image(systemName: "photo")
                    .foregroundStyle(.darkGreen)
            }
    }
}
