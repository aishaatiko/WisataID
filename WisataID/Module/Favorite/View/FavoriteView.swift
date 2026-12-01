//
//  FavoriteView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import SwiftUI

struct FavoriteView: View {

    @StateObject private var presenter: FavoritePresenter
    @State private var timedOutImages: Set<String> = []

    init(presenter: FavoritePresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    private func headerView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Destinasi Favorit")
                .font(.title2)
                .fontWeight(.bold)

            Text("Kumpulan destinasi wisata pilihanmu")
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
                prompt: Text("Cari destinasi wisata...")
                        .foregroundColor(.gray)
            )
            .font(.caption)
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
                title: "Memuat Favorit",
                description: "Mohon tunggu, favorit sedang dimuat.",
                isLoading: true
            )
        } else if !presenter.errorMessage.isEmpty {
            DestinationStateView(
                image: "wifi.slash",
                title: "Gagal Memuat Favorit",
                description: presenter.errorMessage,
                buttonTitle: "Coba Lagi",
            ) {
                presenter.getFavorites()
            }
        } else if presenter.favorites.isEmpty {
            DestinationStateView(
                image: "heart",
                title: "Belum Ada Favorit",
                description: "Simpan destinasi wisata yang kamu sukai untuk melihatnya di sini."
            )
        } else if presenter.filteredFavorites.isEmpty {
            DestinationStateView(
                image: "magnifyingglass",
                title: "Destinasi Tidak Ditemukan",
                description: "Coba gunakan kata kunci pencarian lain.",
                buttonTitle: "Hapus Pencarian"
            ) {
                presenter.searchText = ""
            }
        } else {
            listView()
        }
    }

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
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

#Preview {
    NavigationStack {
        FavoriteView(
            presenter: FavoritePresenter(
                favoriteUseCase: PreviewFavoriteUseCase()
            )
        )
//        .appNavigation()
    }
}
