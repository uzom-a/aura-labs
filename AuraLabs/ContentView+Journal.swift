import SwiftUI

// MARK: - JOURNAL SECTION

extension ContentView {

    var journalSection: some View {

        VStack(alignment: .leading, spacing: 20) {

            Text("How are you feeling?")
                .font(.title2)
                .fontWeight(.bold)

            HStack(spacing: 12) {

                ForEach(emojis, id: \.self) { emoji in

                    Button {

                        selectedEmoji = emoji

                    } label: {

                        Text(emoji)
                            .font(.system(size: 34))
                            .frame(width: 55, height: 55)
                            .background(
                                selectedEmoji == emoji
                                    ? Color.gray.opacity(0.25)
                                    : Color.clear
                            )
                            .cornerRadius(12)

                    }
                    .buttonStyle(.plain)

                }
            }

            Text("Journal Entry")
                .font(.headline)

            TextEditor(text: $journalEntry)
                .frame(height: 130)
                .padding(8)
                .background(Color.gray.opacity(0.12))
                .cornerRadius(12)

            Button {

                saveEntry()

            } label: {

                Text("Save Entry")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(
                        selectedEmoji.isEmpty
                            ? Color.gray
                            : Color.black
                    )
                    .cornerRadius(12)

            }
            .disabled(selectedEmoji.isEmpty)

        }
    }

    // MARK: - SAVE ENTRY

    func saveEntry() {

        guard !selectedEmoji.isEmpty else {
            return
        }

        emojiCounts[selectedEmoji, default: 0] += 1

        let day = Calendar.current.component(
            .day,
            from: Date()
        )

        entryDates.insert(day)

        selectedEmoji = ""
        journalEntry = ""
    }
}
