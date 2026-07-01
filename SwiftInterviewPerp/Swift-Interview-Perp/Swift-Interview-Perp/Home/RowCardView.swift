//
//  RowCardView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 23/06/26.
//

import SwiftUI

struct RowCardView: View {
    let item: FlashcardUIModel
    @State var showAnswer: Bool = false
    
    var body: some View {
        HStack(alignment: .top,
               spacing: 13,
               content: {
            // count label
            countView(item.id)
            // QuestionInfo
            VStack {
                HStack(alignment: .top) {
                    questionInfoView()
                        .onTapGesture {
                            handleTapGesture()
                        }
                    Spacer()
                    trailingView()
                }
               
                if showAnswer {
                    Divider()
                        .background((Color.white.opacity(0.2)))
                    
                    Text(item.detail)
                        .font(.system(size: 14,
                                      weight: .regular))
                        .foregroundStyle(Color.white.opacity(0.6))
                        .onTapGesture {
                            handleTapGesture()
                        }
                }
                    
            }
            
        })
        .padding(15)
        .background(Color("rowBackgroundColor"))
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .inset(by: 0.5)
                .strokeBorder( showAnswer ? item.tint : .clear, lineWidth: 1)
        )
    }
    
    // countView
    @ViewBuilder
    func countView(_ count: Int) -> some View {
        Text(count.description)
    }
    
    // trailing button view
    @ViewBuilder
    func trailingView() -> some View {
        // BookmarkInfo
        Button(action: { }) {
            let color = Color.white
            Image(systemName: "star.fill")
                .font(.system(size: 20,
                              weight: .bold))
                .foregroundStyle(
                    
                    LinearGradient(colors: [color.opacity(0.4),
                                            color.opacity(0.3)],
                                   startPoint: .top,
                                   endPoint: .bottom)
                )
                
                
        }
        // arrow button
        Image(systemName: "arrowtriangle.down.fill")
            .resizable()
            .scaledToFit()
            .frame(width: 10,
                   height: 10)
            .foregroundStyle(Color.white.opacity(0.4))
            .offset(y: showAnswer ? -10 : 10)
            .rotationEffect(showAnswer ? .degrees(180) : .degrees(0))
    }
    
    // row middleInfoView
    @ViewBuilder
    func questionInfoView() -> some View {
        VStack(alignment: .leading) {
            // chipView
            HStack(alignment: .center) {
                // question label
                    chipView(text: item.difficulty.displayName,
                             background: item.tint.opacity(0.2), foregroundColor: item.tint)
                
                // topic label
                chipView(text: item.category.displayName.capitalized,
                         background: Color.white.opacity(0.2),
                         foregroundColor: Color.white.opacity(0.3))
            }
            
            // QuestionView
            Text(item.title)
                .foregroundStyle(Color.white.opacity(0.9))
                .font(.system(size: 15, weight: .medium))
                
            

        }
    }
    // question-level and question-type chip view
    fileprivate func chipView(text: String,
                              background: Color,
                              foregroundColor: Color) -> some View {
        return ChipView(config: .init(text: text, foregroundColor: foregroundColor, backgroundColor: background))
    }
    // handle tap gesture
    fileprivate func handleTapGesture() {
        showAnswer.toggle()
    }
}

