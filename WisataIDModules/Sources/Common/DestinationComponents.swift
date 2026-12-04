//
//  DestinationComponents.swift
//  WisataID
//
//  Created by ais on 28/11/26.
//

import SwiftUI

public struct DestinationStateView: View {
    public let image: String
    public let title: String
    public let description: String
    public var buttonTitle: String?
    public var action: (() -> Void)?
    public var isLoading: Bool = false

    public init(
        image: String,
        title: String,
        description: String,
        buttonTitle: String? = nil,
        action: (() -> Void)? = nil,
        isLoading: Bool = false
    ) {
        self.image = image
        self.title = title
        self.description = description
        self.buttonTitle = buttonTitle
        self.action = action
        self.isLoading = isLoading
    }

    public var body: some View {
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

public struct DestinationImage: View {
    public let image: String
    public let hasTimedOut: Bool
    public let onTimeout: () -> Void

    public init(
        image: String,
        hasTimedOut: Bool,
        onTimeout: @escaping () -> Void
    ) {
        self.image = image
        self.hasTimedOut = hasTimedOut
        self.onTimeout = onTimeout
    }

    public var body: some View {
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

public struct ImagePlaceholder: View {
    public var body: some View {
        RoundedRectangle(cornerRadius: 6)
            .fill(.mediumGreen)
            .frame(width: 100, height: 100)
            .overlay {
                Image(systemName: "photo")
                    .foregroundStyle(.darkGreen)
            }
    }
}
