//
//  ContentView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel: HomeListViewModel
    @State private var progress = 0.4
    @State private var query = ""
    @Environment(NavigationManager.self) private var nav
    let route: AppRoutes
    init(useCase: QuestionUseCase, route: AppRoutes = .swiftUI) {
        self.viewModel = .init(useCase: useCase)
        self.route = route
    }
    
    var body: some View {
        
        ZStack(alignment: .bottom) {
            
            VStack {
                // HeaderView
                HeaderTabView(items: viewModel.headerInfo?.categories ?? [], onTap: { item in
                    viewModel.updateHeader(item)
                })
                .padding(.bottom)
                
                // ListView
                listView()
                    .padding(.horizontal, 10)
            }
            
        }
        //
        .background(Color.black)
        .task {
            await viewModel.fetchCombineRequest()
        }
        .onDisappear {
            viewModel.reset()
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("SwiftUI Interview Prep")
    }
    
    @ViewBuilder
    func listView() -> some View {
        ScrollView {
            LazyVStack {
                ForEach(viewModel.questions) { item in
                        RowCardView(item: item)
                        .onTapGesture {
                            nav.presentFullSheet(.detail(id: item.id, from: route))
                        }
                        .onAppear {
                            Task {
                                await viewModel.fetchNextPage(item.id)
                            }
                        }
                }
            }
            .padding(.bottom, 80)
            
        }
    }
   
}
#Preview {
    NavigationStack {
        ContentView(useCase: HomeListUseCaseImp())
    }
}
