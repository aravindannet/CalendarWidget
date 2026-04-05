import SwiftUI

struct MonthHeaderView: View {
    let date: Date
    let onPrev: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            Button(action: onPrev) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(DesignTokens.Colors.accent))
            }

            Spacer()

            Text(date.monthYearString())
                .font(DesignTokens.Typography.monthTitle)
                .foregroundColor(.white)

            Spacer()

            Button(action: onNext) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(DesignTokens.Colors.accent))
            }
        }
        .padding(.bottom, DesignTokens.Spacing.sectionGap)
    }
}
