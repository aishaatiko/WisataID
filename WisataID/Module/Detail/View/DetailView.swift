//
//  DetailView.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import SwiftUI
import UIKit

struct DetailView: View {
    let id: Int
    @StateObject private var presenter: DetailPresenter
    @State private var imageTimedOut = false
    @State private var showCopyToast = false

    init(id: Int, presenter: DetailPresenter) {
        self.id = id
        _presenter = StateObject(wrappedValue: presenter)
    }

    private func loadingView() -> some View {
        ProgressView("Loading destination...")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private func destinationImage(_ destination: TourismModel) -> some View {
        AsyncImage(url: URL(string: destination.image)) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()

            case .failure:
                imagePlaceholder

            case .empty:
                if imageTimedOut {
                    imagePlaceholder
                } else {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.mediumGreen)

                        ProgressView()
                    }
                    .task(id: destination.image) {
                        imageTimedOut = false

                        do {
                            try await Task.sleep(for: .seconds(10))
                            imageTimedOut = true
                        } catch {
                            return
                        }
                    }
                }

            @unknown default:
                imagePlaceholder
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.darkGreen, lineWidth: 1)
        }
    }

    private var imagePlaceholder: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(.mediumGreen)
            .overlay {
                Image(systemName: "photo")
                    .foregroundStyle(.darkGreen)
            }
    }

    private func destinationInfo(_ destination: TourismModel) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(destination.name)
                .font(.title2)
                .fontWeight(.bold)

            HStack(spacing: 6) {
                Image(systemName: "mappin.and.ellipse")

                Text(destination.address)
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }
        }
    }

    private func descriptionSection(_ destination: TourismModel) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Tentang Destinasi")
                .font(.headline)
                .fontWeight(.semibold)

            Text(destination.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func copyCoordinates(_ destination: TourismModel) {
        UIPasteboard.general.string =
            "\(destination.latitude), \(destination.longitude)"

        withAnimation {
            showCopyToast = true
        }

        Task {
            try? await Task.sleep(for: .seconds(2))

            withAnimation {
                showCopyToast = false
            }
        }
    }

    private func detailContent(_ destination: TourismModel) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                destinationImage(destination)
                destinationInfo(destination)
                descriptionSection(destination)
                coordinateView(destination)
            }
            .padding()
        }
    }

    private func errorView() -> some View {
        VStack(spacing: 12) {
            Image(systemName: "wifi.slash")
                .font(.system(size: 30))
                .foregroundStyle(.darkGreen)
                .padding(20)
                .background(
                    Color.lightGreen,
                    in: Circle()
                )

            Text("Gagal Memuat Destinasi").font(.headline)

            Text("Detail destinasi belum dapat dimuat. Periksa koneksi internet dan coba kembali.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Coba Lagi") {
                presenter.getDestination(id: id)
            }
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundStyle(.white)
            .padding(20)
            .background(Color.darkGreen)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @ViewBuilder
    private func contentView() -> some View {
        if presenter.loadingState {
            loadingView()
        } else if let destination = presenter.destination {
            detailContent(destination)
        } else if !presenter.errorMessage.isEmpty {
            errorView()
        } else {
            ProgressView()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }

    private func favoriteButton() -> some View {
        VStack(spacing: 8) {
            Button {
                handleFavoriteAction()
            } label: { favoriteButtonLabel }
            .disabled(presenter.favoriteLoadingState)

            if !presenter.favoriteErrorMessage.isEmpty {
                Text(presenter.favoriteErrorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
        .padding()
        .background(Color.background)
        .background {
            favoriteAlert
        }
    }

    private func handleFavoriteAction() {
        if presenter.isFavorite {
            presenter.showDeleteConfirmation = true
        } else {
            presenter.toggleFavorite()
        }
    }

    private var favoriteButtonLabel: some View {
        HStack(spacing: 8) {
            if presenter.favoriteLoadingState {
                ProgressView()
                    .tint(presenter.isFavorite ? .darkGreen : .white)
            } else {
                Image(
                    systemName: presenter.isFavorite
                        ? "heart.fill"
                        : "heart"
                )
            }

            Text(presenter.isFavorite
                    ? "Hapus dari Favorit"
                    : "Simpan ke Favorit")
            .fontWeight(.semibold)
        }
        .font(.subheadline)
        .foregroundStyle(
            presenter.isFavorite ? Color.darkGreen : Color.white
        )
        .frame(maxWidth: .infinity)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 10)
                .fill(
                    presenter.isFavorite
                        ? Color.white
                        : Color.darkGreen
                )
        }
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(
                    Color.darkGreen,
                    lineWidth: presenter.isFavorite ? 1 : 0
                )
        }
    }

    private var favoriteAlert: some View {
        EmptyView()
            .alert(
                presenter.showDeleteConfirmation ? "Hapus Favorit?" : "Favorit",
                isPresented: Binding(
                    get: {
                        presenter.showFavoriteAlert || presenter.showDeleteConfirmation
                    },
                    set: { isPresented in
                        if !isPresented {
                            DispatchQueue.main.async {
                                presenter.showFavoriteAlert = false
                                presenter.showDeleteConfirmation = false
                            }
                        }
                    }
                )
            ) {
                if presenter.showDeleteConfirmation {
                    Button("Hapus", role: .destructive) {
                        presenter.showDeleteConfirmation = false
                        presenter.toggleFavorite()
                    }

                    Button("Batal", role: .cancel) {
                        presenter.showDeleteConfirmation = false
                    }
                } else {
                    Button("OK", role: .cancel) {
                        presenter.showFavoriteAlert = false
                    }
                }
            } message: {
                if presenter.showDeleteConfirmation {
                    Text("Apakah Anda yakin ingin menghapus destinasi ini dari Favorit?")
                } else {
                    Text(presenter.favoriteAlertMessage)
                }
            }
            .tint(Color(uiColor: .label))
    }

    var body: some View {
        ZStack {
            Color.background.ignoresSafeArea()
            contentView()
                .safeAreaInset(edge: .bottom) {
                    if !presenter.loadingState,
                       presenter.errorMessage.isEmpty,
                       presenter.destination != nil {
                        favoriteButton()
                    }
                }
                .toolbar(.hidden, for: .tabBar)
                .onAppear {
                    presenter.getDestination(id: id)
                }
        }
    }
}

private extension DetailView {

    private func coordinateView(_ destination: TourismModel) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "location")
                .foregroundStyle(.darkGreen)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Latitude")
                        .font(.caption)
                        .foregroundStyle(.gray)

                    Text(String(destination.latitude))
                        .font(.subheadline)
                        .foregroundStyle(.darkGreen)
                }

                HStack {
                    Text("Longitude")
                        .font(.caption)
                        .foregroundStyle(.gray)

                    Text(String(destination.longitude))
                        .font(.subheadline)
                        .foregroundStyle(.darkGreen)
                }
            }

            Spacer()

            Button {
                copyCoordinates(destination)
            } label: {
                Image(systemName: "document.on.document").foregroundStyle(.darkGreen)
            }
            .accessibilityLabel("Salin koordinat")
            .accessibilityHint("Menyalin latitude dan longitude ke papan klip.")
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.lightGreen)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.darkGreen, lineWidth: 1)
        }
        .overlay {
            if showCopyToast {
                Text("Koordinat berhasil disalin")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.darkGreen)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.lightGreen.opacity(0.85))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .transition(.opacity)
            }
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(
            id: 1,
            presenter: DetailPresenter(
                detailUseCase: PreviewDetailUseCase(),
                favoriteUseCase: PreviewFavoriteUseCase()
            )
        )
    }
}
