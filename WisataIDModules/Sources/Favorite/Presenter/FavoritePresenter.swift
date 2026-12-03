//
//  FavoritePresenter.swift
//  WisataID
//
//  Created by ais on 23/11/26.
//
import Combine
import Foundation
import WisataIDCore

public final class FavoritePresenter: ObservableObject {
    private let favoriteUseCase: FavoriteUseCase

    @Published public var favorites: [TourismModel] = []
    @Published public var loadingState = false
    @Published public var errorMessage = ""
    @Published public var filteredFavorites: [TourismModel] = []
    @Published public var searchText = ""

    private var cancellables = Set<AnyCancellable>()

    public init(favoriteUseCase: FavoriteUseCase) {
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

    public func getFavorites() {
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
