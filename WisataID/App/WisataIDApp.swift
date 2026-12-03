//
//  WisataIDApp.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Data
import SwiftData
import SwiftUI

@main
struct WisataIDApp: App {
    var body: some Scene {
        WindowGroup {
            AppContainerView()
        }
        .modelContainer(for: TourismEntity.self)
    }
}

struct AppContainerView: View {
    @Environment(\.modelContext) private var context
    @State private var presenterFactory: PresenterFactory?

    var body: some View {
        Group {
            if let presenterFactory {
                ContentView(presenterFactory: presenterFactory)
            } else {
                ProgressView()
            }
        }
        .onAppear {
            Injection.initialize(context: context)
            presenterFactory = Injection.resolve(PresenterFactory.self)
        }
    }
}

#Preview {
    AppContainerView()
        .modelContainer(for: TourismEntity.self)
}
