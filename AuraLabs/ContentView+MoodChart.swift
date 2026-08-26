import SwiftUI

// MARK: - MOOD CHART

extension ContentView {

    var moodChartSection: some View {

        VStack(spacing: 20) {

            Text("Your Mood")
                .font(.title2)
                .fontWeight(.bold)

            EmojiPieChartView(
                emojiCounts: emojiCounts
            )
            .frame(width: 280, height: 280)

            EmojiKeyView(
                emojiCounts: emojiCounts
            )

            upliftingMessage

        }
    }

    // MARK: - UPLIFTING MESSAGE

    @ViewBuilder
    var upliftingMessage: some View {

        if let mood = emojiCounts.first(
            where: { $0.value > 5 }
        ) {

            VStack(spacing: 8) {

                Text(mood.key)
                    .font(.largeTitle)

                Text("Your feelings matter.")
                    .font(.headline)

                Text(
                    "You've experienced this feeling several times recently. Remember to give yourself space to reflect, rest, and connect with the people who support you."
                )
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)

            }
            .padding()
            .background(Color.gray.opacity(0.10))
            .cornerRadius(15)

        }
    }
}
