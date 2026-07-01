//
//  CombineQuesView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 26/06/26.
//

import SwiftUI

struct CombineQuesView: View {
    
    @State private var viewModel: CombineQuestionViewModel = .init()
    @Environment(NavigationManager.self) private var nav
    var body: some View {
        GeometryReader(content: { proxy in
            let size = proxy.size
            let spacing: CGFloat = 10
            let gridSize = (size.width - (spacing * 3)) / 2
            let gItem = GridItem(.fixed(gridSize),
                                 spacing: spacing,
                                 alignment: .center)
            VStack {
                
                HeaderTabView(items: viewModel.headerInfo?.categories ?? [], onTap: { item in
                    viewModel.updateHeader(item)
                })
                .padding(.bottom)
                
                gridView(gridSize, spacing: spacing, gItem: gItem)
                .task {
                    await viewModel.fetchCombineRequest()
                }
                .onDisappear {
                    viewModel.reset()
                }
            }
        })
    }
    
    // GridView
    fileprivate func gridView(_ gridSize: CGFloat, spacing: CGFloat, gItem: GridItem) -> some View {
        return ScrollView {
            LazyVGrid(columns: [gItem, gItem],
                      alignment: .center,
                      spacing: spacing) {
                ForEach(viewModel.questions) { item in
                    GridCardView(item: item, size: gridSize, openDetail: { id in
                        nav.presentFullSheet(.detail(id: Int(id) ?? 0, from: .combine))
                    })
                    .onAppear {
                        Task {
                            await viewModel.fetchNextPage(item.id)
                        }
                    }
                }
                
            }
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    NavigationStack {
        CombineQuesView()
            .environment(NavigationManager())
    }
}


extension Color {
    init(hex: String) {
        let cleanHex = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var rgb: UInt64 = 0
        Scanner(string: cleanHex).scanHexInt64(&rgb)
        
        let red = Double((rgb & 0xFF0000) >> 16) / 255.0
        let green = Double((rgb & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0
        
        self.init(red: red, green: green, blue: blue)
    }
}
