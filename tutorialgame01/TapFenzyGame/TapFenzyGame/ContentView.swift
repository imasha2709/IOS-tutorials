import SwiftUI
import Combine

let gameTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

struct ContentView: View {

    @State private var score = 0
    @State private var timeLeft = 10
    @State private var gameStarted = false

    @State private var buttonColor = Color.green
    @State private var isTrap = false

    @State private var buttonSize: CGFloat = 220
    
    // @AppStorage saves the high score to the device's UserDefaults automatically
    @AppStorage("bestScore") private var bestScore = 0

    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack {
                Spacer()

                if timeLeft == 0 {
                    Text("GAME OVER")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.primary)

                    Text("Final Score: \(score)")
                        .font(.title)
                        .foregroundColor(.secondary)
                    
                    Text("Best Score: \(bestScore)")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.blue)
                        .padding(.bottom)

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
                        .foregroundColor(.primary)

                    Spacer()

                    Circle()
                        .fill(buttonColor)
                        .frame(width: max(buttonSize, 20), height: max(buttonSize, 20))
                        .overlay(
                            Text("TAP")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                                .bold()
                        )
                        .onTapGesture {
                            // FIX 1: Ignore taps if the game is over or time ran out
                            guard timeLeft > 0 else { return }
                            
                            if !gameStarted {
                                gameStarted = true
                                score += 1
                            } else {
                                if isTrap {
                                    score = max(0, score - 1)
                                } else {
                                    score += 1
                                }
                            }
                        }

                    Spacer()

                    Text("Time Left: \(timeLeft)")
                        .font(.title2)
                        .foregroundColor(.primary)
                        .padding(.bottom, 40)
                }

                Spacer()
            }
        }
        .onReceive(gameTimer) { _ in
            if gameStarted && timeLeft > 0 {
                timeLeft -= 1
                buttonSize -= 15

                let randomTrap = Bool.random()

                if randomTrap {
                    buttonColor = .gray
                    isTrap = true
                } else {
                    buttonColor = .green
                    isTrap = false
                }
                
                // FIX 2: Move high score logic here so it checks
                // the absolute second the clock strikes 0
                if timeLeft == 0 {
                    if score > bestScore {
                        bestScore = score
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
