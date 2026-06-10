import SwiftUI
import Combine

// 1. Moving the timer out here completely fixes the initialization & concurrency error.
let gameTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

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
                    // Added max() check here to prevent the button from breaking layout
                    // when its size shrinks below 0!
                    .frame(width: max(buttonSize, 20), height: max(buttonSize, 20))
                    .overlay(
                        Text("TAP")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                            .bold()
                    )
                    .onTapGesture {
                        // Prevents the very first tap from penalizing the player if it randomly starts as a trap
                        if !gameStarted {
                            gameStarted = true
                            score += 1
                        } else {
                            if isTrap {
                                score = max(0, score - 1) // Keeps score from dropping below 0
                            } else {
                                score += 1
                            }
                        }
                    }

                Spacer()

                Text("Time Left: \(timeLeft)")
                    .font(.title2)
                    .padding(.bottom, 40)
            }

            Spacer()
        }
        // 2. Listen to the global gameTimer here
        .onReceive(gameTimer) { _ in

            if gameStarted && timeLeft > 0 {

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
