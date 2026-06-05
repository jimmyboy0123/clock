import SwiftUI

struct ContentView: View {
    @State private var use24Hour = true

    private let background = Color(red: 0.10, green: 0.10, blue: 0.18)
    private let accent = Color(red: 0.0, green: 0.83, blue: 0.67)
    private let muted = Color(red: 0.42, green: 0.45, blue: 0.50)

    var body: some View {
        TimelineView(.periodic(from: .now, by: 0.2)) { context in
            let now = context.date

            VStack(spacing: 12) {
                Spacer()

                Text(timeString(from: now))
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(accent)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)

                Text(dateString(from: now))
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.9))

                Text(weekdayString(from: now))
                    .font(.subheadline)
                    .foregroundStyle(muted)

                Button {
                    use24Hour.toggle()
                } label: {
                    Text(use24Hour ? "切换为 12 小时制" : "切换为 24 小时制")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white.opacity(0.9))
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.12))
                        .clipShape(Capsule())
                }
                .padding(.top, 8)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(background.ignoresSafeArea())
        }
    }

    private func timeString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = use24Hour ? "HH:mm:ss" : "hh:mm:ss a"
        return formatter.string(from: date)
    }

    private func dateString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "yyyy年M月d日"
        return formatter.string(from: date)
    }

    private func weekdayString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "EEEE"
        return formatter.string(from: date)
    }
}

#Preview {
    ContentView()
}
