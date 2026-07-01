//
//  DetailHeader.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 29/06/26.
//

import SwiftUI

// ── Detail Header ──────────────────────────────────────────────
struct DetailHeader: View {
   @Environment(\.dismiss) private var dismiss
   var body: some View {
       HStack {
           Button { dismiss() } label: {
               Label("Back", systemImage: "chevron.left")
                   .font(.headline)
                   .foregroundStyle(.white)
                   .padding(.horizontal, 18)
                   .padding(.vertical, 10)
                   .background(.white.opacity(0.18))
                   .clipShape(Capsule())
           }
           Spacer()
           HStack(spacing: 12) {
               CircleButton(systemImage: "bookmark")
               CircleButton(systemImage: "square.and.arrow.up")
           }
       }
       .padding(.horizontal, 24)
       .padding(.top, 20)
   }
}

#Preview {
    DetailHeader()
}
