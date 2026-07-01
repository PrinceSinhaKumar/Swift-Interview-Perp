//
//  QuestionProgressView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 23/06/26.
//

import SwiftUI

struct ProgressViewConfigModel {
    var progress = 0.5
    var size: CGSize = .init(width: 60, height: 60)
    var lineWidth = 4.0
}

struct QuestionProgressView: View {
    var config = ProgressViewConfigModel()
    var body: some View {
        
        ZStack(alignment: .center) {
            Circle()
                .stroke(Color.gray, style: .init(lineWidth: config.lineWidth))
            Circle()
                .trim(from: 0, to: config.progress)
                .stroke(
                    .selected
                    , style: StrokeStyle(lineWidth: config.lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90)) // Start at top
                .animation(.easeInOut(duration: 0.4), value: config.progress)
            
            Text("\(Int(config.progress * 100))%")
                .font(.caption)
                .monospacedDigit()
        }
        .frame(width: config.size.width,
               height: config.size.height)
    }
}

#Preview {
    QuestionProgressView()
}
