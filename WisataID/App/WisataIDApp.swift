//
//  WisataIDApp.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Common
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
    @State private var viewFactory: ViewFactory?

    var body: some View {
        Group {
            if let viewFactory {
                ContentView(viewFactory: viewFactory)
            } else {
                ProgressView()
            }
        }
        .onAppear {
            guard viewFactory == nil else { return }
            Injection.initialize(context: context)
            viewFactory = Injection.resolve(ViewFactory.self)
        }
    }
}

#Preview {
    AppContainerView()
        .modelContainer(for: TourismEntity.self, inMemory: true)
}
