//
//  FavoriteView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import Common
import SwiftUI
import WisataIDCore

public struct FavoriteView: View {

    @StateObject private var presenter: FavoritePresenter
    @State private var timedOutImages: Set<String> = []

    public init(presenter: FavoritePresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    private func headerView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("favorite_header_title".localized)
                .font(.title2)
                .fontWeight(.bold)

            Text("favorite_header_subtitle".localized)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    private func searchField() -> some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.darkGreen)

            TextField(
                "",
                text: $presenter.searchText,
                prompt: Text("home_search_placeholder".localized)
                        .foregroundColor(.gray)
            )
            .font(.caption)
            .foregroundStyle(Color.darkGreen)
            .submitLabel(.search)
        }
        .padding(10)
        .background(Color.lightGreen)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.darkGreen, lineWidth: 1)
        }
    }

    private func destinationCard(
        _ destination: TourismModel
    ) -> some View {
        NavigationLink(
            value: AppRoute.detail(id: destination.id)
        ) {
            HStack(spacing: 12) {
                DestinationImage(
                    image: destination.image,
                    hasTimedOut: timedOutImages.contains(destination.image)
                ) {
                    timedOutImages.insert(destination.image)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(destination.name)
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundStyle(.darkGreen)

                    Text(destination.address)
                        .font(.caption)
                        .foregroundStyle(.gray)
                }

                Spacer()
            }
            .padding(4)
            .background(Color.lightGreen)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }

    private func listView() -> some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: 8) {
                ForEach(presenter.filteredFavorites) { destination in
                    destinationCard(destination)
                }
            }
        }
    }

    @ViewBuilder
    private func contentView() -> some View {
        if presenter.loadingState {
            DestinationStateView(
                image: "hourglass",
                title: "favorite_loading_title".localized,
                description: "favorite_loading_desc".localized,
                isLoading: true
            )
        } else if !presenter.errorMessage.isEmpty {
            DestinationStateView(
                image: "wifi.slash",
                title: "favorite_error_title".localized,
                description: presenter.errorMessage,
                buttonTitle: "common_retry_button".localized,
            ) {
                presenter.getFavorites()
            }
        } else if presenter.favorites.isEmpty {
            DestinationStateView(
                image: "heart",
                title: "favorite_empty_title".localized,
                description: "favorite_empty_desc".localized
            )
        } else if presenter.filteredFavorites.isEmpty {
            DestinationStateView(
                image: "magnifyingglass",
                title: "home_empty_search_title".localized,
                description: "home_empty_search_desc".localized,
                buttonTitle: "home_clear_search_button".localized
            ) {
                presenter.searchText = ""
            }
        } else {
            listView()
        }
    }

    public var body: some View {
        ZStack {
            Color.backgroundColor.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 16) {
                headerView()
                searchField()
                contentView()
            }
            .padding(.horizontal)
            .padding(.top)
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                presenter.getFavorites()
                presenter.searchText = ""
            }
        }
    }
}
