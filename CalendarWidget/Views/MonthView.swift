import SwiftUI
import WidgetKit

struct MonthView: View {
    @StateObject private var viewModel = CalendarViewModel()
    @State private var dragOffset: CGFloat = 0
    @State private var isAnimating = false

    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: DesignTokens.Spacing.cellGap),
        count: 7
    )
    private let daySymbols = Calendar.current.veryShortWeekdaySymbols

    var body: some View {
        ZStack {
            Color(DesignTokens.Colors.background).ignoresSafeArea()

            VStack(spacing: 0) {
                if let data = viewModel.monthData {
                    MonthHeaderView(
                        date: data.referenceDate,
                        onPrev: { navigate(delta: -1) },
                        onNext: { navigate(delta: 1) }
                    )
                    .padding(.horizontal, DesignTokens.Spacing.screenPadding)
                    .padding(.top, DesignTokens.Spacing.screenPadding)

                    monthGrid(data: data)
                        .offset(x: dragOffset)
                        .gesture(swipeGesture)
                        .animation(DesignTokens.Animation.monthTransition, value: dragOffset)
                } else {
                    VStack {
                        Spacer()
                        ProgressView()
                            .tint(Color(DesignTokens.Colors.accent))
                        Spacer()
                    }
                }
            }
        }
        .task { await viewModel.loadCurrentMonth() }
    }

    private var swipeGesture: some Gesture {
        DragGesture(minimumDistance: 30)
            .onChanged { value in
                dragOffset = value.translation.width * 0.3
            }
            .onEnded { value in
                let threshold: CGFloat = 60
                withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                    dragOffset = 0
                }
                if value.translation.width < -threshold {
                    navigate(delta: 1)
                } else if value.translation.width > threshold {
                    navigate(delta: -1)
                }
            }
    }

    private func navigate(delta: Int) {
        guard !isAnimating else { return }
        isAnimating = true
        viewModel.navigateMonth(by: delta)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            isAnimating = false
        }
    }

    private func monthGrid(data: MonthData) -> some View {
        ScrollView {
            VStack(spacing: DesignTokens.Spacing.cellGap) {
                LazyVGrid(columns: columns, spacing: DesignTokens.Spacing.cellGap) {
                    ForEach(daySymbols, id: \.self) { symbol in
                        Text(symbol)
                            .font(DesignTokens.Typography.weekdayHeader)
                            .foregroundColor(Color(DesignTokens.Colors.textSecondary))
                            .frame(maxWidth: .infinity)
                    }
                }

                LazyVGrid(columns: columns, spacing: DesignTokens.Spacing.cellGap) {
                    ForEach(data.days) { day in
                        DayCellView(day: day)
                    }
                }
            }
            .padding(DesignTokens.Spacing.screenPadding)
        }
    }
}
