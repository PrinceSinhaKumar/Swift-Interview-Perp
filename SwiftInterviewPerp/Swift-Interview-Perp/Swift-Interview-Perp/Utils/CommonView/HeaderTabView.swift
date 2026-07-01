//
//  HeaderTabView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import SwiftUI

struct HeaderTabView: View {
    let items: [CategoryChipModel]
    let onTap: (CategoryChipModel) -> ()
    var body: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(items) { item in
                    ChipView(config: .init(text: item.name.capitalized,
                                           foregroundColor: item.isSelected ? Color.white.opacity(0.9) : Color.white.opacity(0.5),
                                           backgroundColor: item.isSelected ? Color.selected: Color.white.opacity(0.4),
                                           borderColor: item.isSelected ? .clear : Color.white.opacity(0.7),
                                           cornerRadius: 15,
                                           horizontalPadding: 16,
                                           verticalPadding: 7,
                                           font: .footnote,
                                           fontWeight: .bold))
                    .onTapGesture {
                            onTap(item)
                    }
                }
            }
            .padding(.horizontal, 10)
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    HeaderTabView(items: [.init(name: "All", isSelected: true)], onTap: { item in })
}
