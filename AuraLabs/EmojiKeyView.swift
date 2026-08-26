import SwiftUI

// MARK: - EMOJI KEY

struct EmojiKeyView: View {

    let emojiCounts: [String: Int]

    let emojiOrder = [
        "😊",
        "😢",
        "😡",
        "😴",
        "😰"
    ]

    let colors: [Color] = [
        .yellow,
        .blue,
        .red,
        .purple,
        .orange
    ]

    var body: some View {

        VStack(spacing: 10) {

            ForEach(
                Array(emojiOrder.enumerated()),
                id: \.offset
            ) { index, emoji in

                HStack {

                    Circle()
                        .fill(colors[index])
                        .frame(
                            width: 12,
                            height: 12
                        )

                    Text(emoji)

                    Spacer()

                    Text(
                        "\(emojiCounts[emoji] ?? 0)"
                    )
                    .foregroundColor(.secondary)

                }
            }
        }
        .padding(.horizontal)
    }
}
