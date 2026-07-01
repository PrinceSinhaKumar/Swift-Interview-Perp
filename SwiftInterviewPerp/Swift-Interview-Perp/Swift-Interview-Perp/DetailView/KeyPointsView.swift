import SwiftUI

// ── Key Points Component ───────────────────────────────────────
struct KeyPointsView: View {
    let points: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Key points".uppercased())
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.gray)
            ForEach(points, id: \.self) { point in
                HStack(alignment: .top) {
                    Image(systemName: "circle.fill")
                        .imageScale(.small)
                        .font(.system(size: 10))
                        .foregroundStyle(.green)
                        .offset(y: 4)
                    Text(point)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(.white.opacity(0.8))
                        .lineLimit(nil)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(.black)
        .cornerRadius(20)
    }
}
