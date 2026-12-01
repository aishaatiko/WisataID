//
//  DetailPresenter.swift
//  WisataID
//
//  Created by ais on 21/11/26.
//

import Combine
import Foundation

class DetailPresenter: ObservableObject {
    private var cancellables = Set<AnyCancellable>()

    private let detailUseCase: DetailUseCase
    private let favoriteUseCase: FavoriteUseCase

    @Published var destination: TourismModel?
    @Published var loadingState = false
    @Published var errorMessage = ""

    @Published var isFavorite = false
    @Published var favoriteLoadingState = false
    @Published var favoriteErrorMessage = ""

    @Published var showFavoriteAlert = false
    @Published var favoriteAlertMessage = ""
    @Published var showDeleteConfirmation = false

    init(
        detailUseCase: DetailUseCase,
        favoriteUseCase: FavoriteUseCase
    ) {
        self.detailUseCase = detailUseCase
        self.favoriteUseCase = favoriteUseCase
    }

    func getDestination(id: Int) {
        loadingState = true
        errorMessage = ""
        isFavorite = false
        favoriteErrorMessage = ""

        detailUseCase.getDestination(id: id)
            .receive(on: RunLoop.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self else { return }
                    switch completion {
                    case .failure(let error):
                        self.errorMessage = error.localizedDescription
                        self.loadingState = false
                    case .finished:
                        self.loadingState = false
                    }
                },
                receiveValue: { [weak self] destination in
                    self?.destination = destination
                    self?.checkFavoriteStatus(id: destination.id)
                }
            )
            .store(in: &cancellables)
    }

    func checkFavoriteStatus(id: Int) {
        favoriteErrorMessage = ""

        favoriteUseCase.isFavorite(id: id)
            .receive(on: RunLoop.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(let error) = completion {
                        self?.favoriteErrorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] isFavorite in
                    self?.isFavorite = isFavorite
                }
            )
            .store(in: &cancellables)
    }

    func toggleFavorite() {
        guard let destination, !favoriteLoadingState else {
            return
        }

        favoriteLoadingState = true
        favoriteErrorMessage = ""

        let shouldAdd = !isFavorite

        let publisher = shouldAdd
            ? favoriteUseCase.addFavorite(destination)
            : favoriteUseCase.removeFavorite(id: destination.id)

        publisher
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self else { return }

                    switch completion {
                    case .failure(let error):
                        self.favoriteErrorMessage = error.localizedDescription

                    case .finished:
                        break
                    }

                    self.favoriteLoadingState = false
                },
                receiveValue: { [weak self] success in
                    guard let self, success else {
                        return
                    }

                    self.isFavorite = shouldAdd

                    if shouldAdd {
                        self.favoriteAlertMessage = "Berhasil ditambahkan ke Favorit."
                        self.showFavoriteAlert = true
                    }
                }
            )
            .store(in: &cancellables)
    }
}
