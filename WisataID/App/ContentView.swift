//
//  ContentView.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import About
import Common
import Favorite
import Home
import SwiftUI

struct ContentView: View {
    @State private var router = AppRouter()

    private let homePresenter: HomePresenter
    private let favoritePresenter: FavoritePresenter
    private let presenterFactory: PresenterFactory

    init(presenterFactory: PresenterFactory) {
        self.presenterFactory = presenterFactory
        self.homePresenter = presenterFactory.makeHomePresenter()
        self.favoritePresenter = presenterFactory.makeFavoritePresenter()
    }

    var body: some View {
        TabView {
            NavigationStack(path: $router.homePath) {
                HomeView(presenter: homePresenter)
                    .appNavigation(presenterFactory: presenterFactory)
            }
            .tabItem {
                Label("tab_home".localized, systemImage: "house")
            }

            NavigationStack(path: $router.favoritePath) {
                FavoriteView(presenter: favoritePresenter)
                    .appNavigation(presenterFactory: presenterFactory)
            }
            .tabItem {
                Label("tab_favorite".localized, systemImage: "heart")
            }

            NavigationStack {
                AboutView()
            }
            .tabItem {
                Label("tab_about".localized, systemImage: "person")
            }
        }
        .environment(router)
        .tint(.darkGreen)
        .background(Color.lightGreen)
    }
}
