//
//  FavoritePresenter.swift
//  WisataID
//
//  Created by ais on 23/11/26.
//
import Combine
import Foundation

final class FavoritePresenter: ObservableObject {
    private let favoriteUseCase: FavoriteUseCase

    @Published var favorites: [TourismModel] = []
    @Published var loadingState = false
    @Published var errorMessage = ""
    @Published var filteredFavorites: [TourismModel] = []
    @Published var searchText = ""

    private var cancellables = Set<AnyCancellable>()

    init(favoriteUseCase: FavoriteUseCase) {
        self.favoriteUseCase = favoriteUseCase
        setupSearch()
    }

    private func setupSearch() {
        Publishers.CombineLatest($favorites, $searchText)
            .map { favorites, keyword -> [TourismModel] in
                let keyword = keyword.trimmingCharacters(
                    in: .whitespacesAndNewlines
                )

                guard !keyword.isEmpty else {
                    return favorites
                }

                return favorites.filter { destination in
                    destination.name.localizedCaseInsensitiveContains(keyword) ||
                    destination.address.localizedCaseInsensitiveContains(keyword)
                }
            }
            .sink { [weak self] results in
                self?.filteredFavorites = results
            }
            .store(in: &cancellables)
    }

    func getFavorites() {
        loadingState = true
        errorMessage = ""

        favoriteUseCase.getFavorites()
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
                receiveValue: { [weak self] favorites in
                    self?.favorites = favorites
                }
            )
            .store(in: &cancellables)
    }
}
