//
//  GridCardView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import SwiftUI

struct GridCardView: View {
    let item: FlashcardUIModel
    let size: CGFloat
    let openDetail: (String) -> ()
    var body: some View {
        ZStack(content: {
            VStack(alignment: .leading, spacing: 15) {
                HStack {
                    ChipView(config: .init(text: item.category.displayName, foregroundColor: Color.white.opacity(0.9), backgroundColor: Color.white.opacity(0.4), font: .footnote, fontWeight: .bold))
                    Spacer()
                    Text( "#" + item.id.description)
                        .foregroundStyle(Color.black.opacity(0.6))
                        .font(.system(size: 12, weight: .bold))
                }
                
                Text(item.title)
                    .font(.system(size: 18, weight: .bold))
                
                Spacer()
                HStack {
                    Label {
                        Text(item.difficulty.displayName)
                            .foregroundStyle(Color.white)
                            .font(.system(size: 12, weight: .bold))
                    } icon: {
                        Image(systemName: "circle.fill")
                            .resizable()
                            .frame(width: 8, height: 8)
                            .foregroundStyle(item.difficulty.badgeColor.opacity(0.6))
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        openDetail(item.id.description)
                    }) {
                        HStack(spacing: 3) {
                            Text("Expand")
                                .foregroundStyle(Color.white.opacity(0.7))
                                .font(.system(size: 12, weight: .semibold))
                            Image(systemName: "arrow.up.right")
                                .resizable()
                                .frame(width: 8, height: 8)
                                .foregroundStyle(Color.white)
                                .offset(y: -1)
                        }
                    }
                    
                }
            }
            .padding(15)
        })
        .background(item.tint)
        .frame(width: size,
               height: size,
               alignment: .leading)
        .cornerRadius(25)
    }
}

