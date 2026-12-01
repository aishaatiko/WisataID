//
//  HomeView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var presenter: HomePresenter
    @State private var timedOutImages: Set<String> = []

    init(presenter: HomePresenter) {
        _presenter = StateObject(wrappedValue: presenter)
    }

    private func headerView() -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Explore Indonesia")
                .font(.title2)
                .fontWeight(.bold)

            Text("Temukan destinasi menarik di Indonesia")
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

    private func destinationCard(_ destination: TourismModel) -> some View {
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
                ForEach(presenter.displayedDestinations) { destination in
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
                title: "Memuat Destinasi",
                description: "Mohon tunggu, destinasi sedang dimuat.",
                isLoading: true
            )
        } else if !presenter.errorMessage.isEmpty {
            DestinationStateView(
                image: "wifi.slash",
                title: "Gagal Memuat Destinasi",
                description: "Destinasi belum dapat dimuat. Periksa koneksi internet dan coba kembali.",
                buttonTitle: "Coba Lagi"
            ) {
                if presenter.hasSearched {
                    presenter.searchDestinations(
                        query: presenter.searchText
                    )
                } else {
                    presenter.getDestinations()
                }
            }
        } else if presenter.displayedDestinations.isEmpty {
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
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            if presenter.destinations.isEmpty && !presenter.hasSearched {
                presenter.getDestinations()
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(
            presenter: HomePresenter(
                homeUseCase: PreviewHomeUseCase(),
                searchUseCase: PreviewSearchUseCase(),
            )
        )
//        .appNavigation()
    }
}
