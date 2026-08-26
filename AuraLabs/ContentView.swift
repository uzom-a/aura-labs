import SwiftUI

struct ContentView: View {

    // Passcode
    @State var passcode = ""
    @State var isUnlocked = false

    // Journal
    @State var selectedEmoji = ""
    @State var journalEntry = ""

    // Saved Entries
    @State var emojiCounts: [String: Int] = [
        "😊": 0,
        "😢": 0,
        "😡": 0,
        "😴": 0,
        "😰": 0
    ]

    @State var entryDates: Set<Int> = []

    let correctPasscode = "1234"

    let emojis = [
        "😊",
        "😢",
        "😡",
        "😴",
        "😰"
    ]

    var body: some View {
        NavigationStack {
            if isUnlocked {
                ScrollView {
                    VStack(spacing: 28) {
                        auraLabsLogo
                        journalSection
                        Divider()
                        moodChartSection
                        Divider()
                        calendarSection
                    }
                    .padding()
                }
            } else {
                passcodeView
            }
        }
    }

    // MARK: - AURALABS LOGO

    var auraLabsLogo: some View {
        Text("AURALABS")
            .font(.system(size: 38, weight: .bold))
            .tracking(4)
            .foregroundStyle(
                LinearGradient(
                    colors: [
                        .red,
                        .orange,
                        .yellow,
                        .green,
                        .blue,
                        .purple,
                        .pink
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .padding(.top)
    }
}

#Preview {
    ContentView()
}
