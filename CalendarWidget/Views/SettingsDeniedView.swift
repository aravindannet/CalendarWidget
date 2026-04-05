import SwiftUI

struct SettingsDeniedView: View {
    var body: some View {
        ZStack {
            Color(DesignTokens.Colors.background).ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                Image(systemName: "calendar.badge.exclamationmark")
                    .font(.system(size: 64, weight: .thin))
                    .foregroundColor(Color(DesignTokens.Colors.accent))

                VStack(spacing: 12) {
                    Text("Calendar Access Denied")
                        .font(DesignTokens.Typography.monthTitle)
                        .foregroundColor(.white)

                    Text("To use this app, you need to grant\ncalendar access in Settings.")
                        .font(DesignTokens.Typography.eventTitle)
                        .foregroundColor(Color(DesignTokens.Colors.textSecondary))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }

                Button {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                } label: {
                    Text("Open Settings")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color(DesignTokens.Colors.accent))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding(.horizontal, 32)

                Spacer()
            }
            .padding(DesignTokens.Spacing.screenPadding)
        }
    }
}
