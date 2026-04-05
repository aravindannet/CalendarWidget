import SwiftUI

struct PermissionView: View {
    @EnvironmentObject var permissionVM: PermissionViewModel
    @State private var isPulsing = false

    var body: some View {
        ZStack {
            Color(DesignTokens.Colors.background).ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                Image(systemName: "calendar")
                    .font(.system(size: 64, weight: .thin))
                    .foregroundColor(Color(DesignTokens.Colors.accent))
                    .scaleEffect(isPulsing ? 1.05 : 1.0)
                    .animation(
                        .easeInOut(duration: 2).repeatForever(autoreverses: true),
                        value: isPulsing
                    )
                    .onAppear { isPulsing = true }

                VStack(spacing: 12) {
                    Text("Calendar Access")
                        .font(DesignTokens.Typography.monthTitle)
                        .foregroundColor(.white)

                    Text("To show your events, this app needs\nread access to your calendars.")
                        .font(DesignTokens.Typography.eventTitle)
                        .foregroundColor(Color(DesignTokens.Colors.textSecondary))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }

                Button {
                    Task { await permissionVM.requestAccess() }
                } label: {
                    Text("Allow Calendar Access")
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
