import SwiftUI

struct ContentView: View {

    @State private var score = 0
    @State private var timeLeft = 10
    @State private var gameStarted = false

    // Trap colour
    @State private var buttonColor = Color.green
    @State private var isTrap = false

    // Shrinking button
    @State private var buttonSize: CGFloat = 220

    var body: some View {

        VStack {

            Spacer()

            // Game Over Screen
            if timeLeft == 0 {

                Text("GAME OVER")
                    .font(.largeTitle)
                    .bold()

                Text("Final Score: \(score)")
                    .font(.title)

                Button("Play Again") {
                    score = 0
                    timeLeft = 10
                    buttonSize = 220
                    buttonColor = .green
                    isTrap = false
                    gameStarted = false
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)

            } else {

                Text("Score: \(score)")
                    .font(.largeTitle)
                    .bold()

                Spacer()

                Circle()
                    .fill(buttonColor)
                    .frame(width: max(buttonSize, 20), height: max(buttonSize, 20)) // Prevent negative sizing
                    .overlay(
                        Text("TAP")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                            .bold()
                    )
                    .onTapGesture {
                        gameStarted = true

                        if isTrap {
                            score -= 1
                        } else {
                            score += 1
                        }
                    }

                Spacer()

                Text("Time Left: \(timeLeft)")
                    .font(.title2)
                    .padding(.bottom, 40)
            }

            Spacer()
        }
        // Replaces .onReceive(timer) safely with modern Swift Concurrency
        .task(id: gameStarted) {
            guard gameStarted else { return }
            
            while timeLeft > 0 {
                try? await Task.sleep(nanoseconds: 1_000_000_000) // Sleep 1 second
                
                timeLeft -= 1

                // Shrinking button
                buttonSize -= 15

                // Trap colour
                let randomTrap = Bool.random()

                if randomTrap {
                    buttonColor = .gray
                    isTrap = true
                } else {
                    buttonColor = .green
                    isTrap = false
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
