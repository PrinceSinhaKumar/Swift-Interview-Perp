//
//  AppTabView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 25/06/26.
//

import SwiftUI

struct AppTabView: View {
    @Environment(NavigationManager.self) private var nav
    @State private var selectedTab: Tabs = .swiftUI

    var body: some View {
        @Bindable var nav = nav

        TabView(selection: $selectedTab) {
            ContentView(useCase: HomeListUseCaseImp(), route: .swiftUI)
                .tabItem { Label("SwiftUI", systemImage: "swift") }
                .tag(Tabs.swiftUI)

            NavigationStack(path: $nav.combinePath,
                            root: {
                CombineQuesView()
                    
            })
            .tabItem { Label("Combine", systemImage: "c.circle") }
            .tag(Tabs.combine)

            ContentView(useCase: ConcurrencyListUseCaseImp(), route: .swiftConcurrency)
                .tabItem { Label("SwiftConcurrency", systemImage: "contextualmenu.and.pointer.arrow") }
                .tag(Tabs.swiftConcurrency)
        }
        .onChange(of: selectedTab) { oldValue, newValue in
            if newValue == oldValue {
                nav.popToRoot(in: newValue)
            }
        }
        .sheet(item: $nav.sheet) { destination in
            modalView(for: destination)
        }
        .fullScreenCover(item: $nav.fullScreen) { destination in  // Bug 1 fix
            modalView(for: destination)
        }
    }

    @ViewBuilder
    private func modalView(for destination: ModalDestination) -> some View {
        switch destination {
        case .detail(let id, let route):
            DetailView(id: id, route: route)
        }
    }
}

#Preview {
    let navigationManager = NavigationManager()
    AppTabView()
        .environment(navigationManager)
}

struct SwiftConcurrencyView: View {
    var body: some View {
        Text("SwiftConcurrency")
    }
}
