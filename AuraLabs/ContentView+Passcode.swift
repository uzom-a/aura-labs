import SwiftUI

// MARK: - PASSCODE VIEW

extension ContentView {

    var passcodeView: some View {

        VStack(spacing: 30) {

            Spacer()

            auraLabsLogo

            Text("Enter Your Passcode")
                .font(.title2)
                .fontWeight(.semibold)

            SecureField("Passcode", text: $passcode)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: 280)

            Button {

                if passcode == correctPasscode {
                    isUnlocked = true
                }

            } label: {

                Text("Enter")
                    .fontWeight(.semibold)
                    .frame(maxWidth: 280)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.black)
                    .cornerRadius(12)

            }

            Spacer()

        }
        .padding()
        .onAppear {

            // Reset passcode whenever app launches
            passcode = ""
            isUnlocked = false

        }
    }
}
