//
//  ChipView.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 26/06/26.
//

import SwiftUI

struct ChipViewConfig: Equatable {
    var text: String
    var foregroundColor: Color
    var backgroundColor: Color
    var borderColor: Color?
    var borderWidth: CGFloat
    var cornerRadius: CGFloat
    var horizontalPadding: CGFloat
    var verticalPadding: CGFloat
    var font: Font
    var fontWeight: Font.Weight
    var icon: String?
    init(
        text: String,
        foregroundColor: Color = .primary,
        backgroundColor: Color = Color(.systemGray5),
        borderColor: Color? = nil,
        borderWidth: CGFloat = 1,
        cornerRadius: CGFloat = 8,
        horizontalPadding: CGFloat = 8,
        verticalPadding: CGFloat = 4,
        font: Font = .footnote,
        fontWeight: Font.Weight = .semibold,
        icon: String? = nil
    ) {
        self.text = text
        self.foregroundColor = foregroundColor
        self.backgroundColor = backgroundColor
        self.borderColor = borderColor
        self.borderWidth = borderWidth
        self.cornerRadius = cornerRadius
        self.horizontalPadding = horizontalPadding
        self.verticalPadding = verticalPadding
        self.font = font
        self.fontWeight = fontWeight
        self.icon = icon
    }
}

struct ChipView: View {
    let config: ChipViewConfig

    init(config: ChipViewConfig) {
        self.config = config
    }

    var body: some View {
        HStack(spacing: 4) {
            if let icon = config.icon {
                Image(systemName: icon)
                    .font(.system(size: 13, weight: .bold))
            }
            Text(config.text)
                .font(config.font)
                .fontWeight(config.fontWeight)
                .fixedSize()
        }
        .foregroundStyle(config.foregroundColor)
        .padding(.horizontal, config.horizontalPadding)
        .padding(.vertical, config.verticalPadding)
        .background(
            RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                .fill(config.backgroundColor)
        )
        .overlay(
            Group {
                if let border = config.borderColor {
                    RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous)
                        .stroke(border, lineWidth: config.borderWidth)
                }
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: config.cornerRadius, style: .continuous))
    }
}

#Preview {
    VStack(spacing: 12) {
        ChipView(config: .init(text: "Beginner", foregroundColor: .white, backgroundColor: .blue))
        ChipView(config: .init(text: "Combine", foregroundColor: .black, backgroundColor: Color(.systemGray5)))
        ChipView(config: .init(text: "Advanced", foregroundColor: .red, backgroundColor: .clear, borderColor: .red))
    }
    .padding()
}
