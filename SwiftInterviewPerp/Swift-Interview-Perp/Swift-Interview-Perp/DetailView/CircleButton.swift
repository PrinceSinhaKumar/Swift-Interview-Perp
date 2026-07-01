import SwiftUI

// ── Circle Button ──────────────────────────────────────────────
struct CircleButton: View {
    let systemImage: String
    var body: some View {
        Button { } label: {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(.white.opacity(0.18))
                .clipShape(Circle())
        }
    }
}
