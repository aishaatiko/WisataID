//
//  HomePresenter.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//
import Combine
import Foundation
import WisataIDCore

public class HomePresenter: ObservableObject {

    private var cancellables = Set<AnyCancellable>()
    private var requestCancellable: AnyCancellable?
    private var activeRequestID = UUID()

    private let homeUseCase: HomeUseCase
    private let searchUseCase: SearchUseCase

    @Published public var destinations: [TourismModel] = []
    @Published public var searchResults: [TourismModel] = []
    @Published public var loadingState = true
    @Published public var errorMessage = ""
    @Published public var searchText = ""
    @Published public var hasSearched = false

    var displayedDestinations: [TourismModel] {
        hasSearched ? searchResults : destinations
    }

    public init(
        homeUseCase: HomeUseCase,
        searchUseCase: SearchUseCase
    ) {
        self.homeUseCase = homeUseCase
        self.searchUseCase = searchUseCase
        observeSearchText()
    }

    private func observeSearchText() {
        $searchText
            .dropFirst()
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .sink { [weak self] trimmedQuery in
                guard let self else { return }

                if trimmedQuery.isEmpty {
                    self.requestCancellable?.cancel()
                    self.activeRequestID = UUID()
                    self.searchResults = []
                    self.hasSearched = false
                    self.errorMessage = ""
                    self.loadingState = false
                } else {
                    self.searchDestinations(query: trimmedQuery)
                }
            }
            .store(in: &cancellables)
    }

    public func getDestinations() {
        requestCancellable?.cancel()

        activeRequestID = UUID()
        let requestID = activeRequestID

        searchText = ""
        searchResults = []
        hasSearched = false

        loadingState = true
        errorMessage = ""

        requestCancellable = homeUseCase.getDestinations()
            .receive(on: RunLoop.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    guard let self,
                          self.activeRequestID == requestID else {
                        return
                    }

                    switch completion {
                    case .failure(let error):
                        self.errorMessage = error.localizedDescription
                        self.loadingState = false

                    case .finished:
                        self.loadingState = false
                    }
                },
                receiveValue: { [weak self] destinations in
                    guard let self,
                          self.activeRequestID == requestID else {
                        return
                    }

                    self.destinations = destinations
                }
            )
    }

    public func searchDestinations(query: String) {
        let trimmedQuery = query.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedQuery.isEmpty else {
            getDestinations()
            return
        }

        requestCancellable?.cancel()

        activeRequestID = UUID()
        let requestID = activeRequestID

        loadingState = true
        errorMessage = ""
        hasSearched = true
        searchResults = []

        requestCancellable = searchUseCase.searchDestinations(
            query: trimmedQuery
        )
        .receive(on: RunLoop.main)
        .sink(
            receiveCompletion: { [weak self] completion in
                guard let self,
                      self.activeRequestID == requestID else {
                    return
                }

                switch completion {
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.loadingState = false

                case .finished:
                    self.loadingState = false
                }
            },
            receiveValue: { [weak self] results in
                guard let self,
                      self.activeRequestID == requestID else {
                    return
                }

                self.searchResults = results
            }
        )
    }
}
