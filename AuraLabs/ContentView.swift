import SwiftUI

struct ContentView: View {

    // Passcode
    @State var passcode = ""
    @State var isUnlocked = false

    let correctPasscode = "1234"

    var body: some View {
        NavigationStack {
            if isUnlocked {
                Text("Unlocked!")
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
