import SwiftUI

// ── Answer Card Component ───────────────────────────────────
struct AnswerCardView: View {
    let answer: String
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Answer".uppercased())
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.gray)
            Text(answer)
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.black)
        .cornerRadius(20)
    }
}
