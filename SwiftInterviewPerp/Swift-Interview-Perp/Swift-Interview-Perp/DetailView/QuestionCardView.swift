import SwiftUI

// ── Question Card Component ──────────────────────────────────
struct QuestionCardView: View {
    let item: CombineDetailItem?
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            ChipView(config: .init(text: item?.category.uppercased() ?? "",
                                   backgroundColor: Color.white.opacity(0.18),
                                   cornerRadius: 15,
                                   horizontalPadding: 12,
                                   verticalPadding: 6,
                                   font: .system(size: 13),
                                   fontWeight: .bold,
                                   icon: item?.categoryIcon))
            Text(item?.question ?? "")
                .font(.system(size: 22, weight: .bold))
            HStack {
                ChipView(config: .init(text: item?.difficulty.capitalized ?? "",
                                       backgroundColor: Color.white.opacity(0.18),
                                       cornerRadius: 15,
                                       horizontalPadding: 12,
                                       verticalPadding: 6,
                                       font: .system(size: 13),
                                       fontWeight: .medium))
                ChipView(config: .init(text: "# " + (item?.id.description ?? ""),
                                       backgroundColor: Color.white.opacity(0.18),
                                       cornerRadius: 15,
                                       horizontalPadding: 12,
                                       verticalPadding: 6,
                                       font: .system(size: 13),
                                       fontWeight: .medium))
                ChipView(config: .init(text: item?.readTime.capitalized ?? "",
                                       backgroundColor: Color.white.opacity(0.18),
                                       cornerRadius: 15,
                                       horizontalPadding: 12,
                                       verticalPadding: 6,
                                       font: .system(size: 13),
                                       fontWeight: .medium,
                                       icon: "clock"))
            }
        }
    }
}
