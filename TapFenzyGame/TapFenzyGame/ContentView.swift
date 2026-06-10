import SwiftUI

struct ContentView: View {

    @State private var score = 0
    @State private var timeLeft = 10
    @State private var gameStarted = false

    var body: some View {

        VStack {

            Spacer()

            Text("Score: \(score)")
                .font(.largeTitle)
                .bold()

            Spacer()

            Circle()
                .fill(Color.blue)
                .frame(width: 220, height: 220)
                .overlay(
                    Text("TAP")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .bold()
                )
                .onTapGesture {
                    if timeLeft > 0 {
                        score += 1
                        gameStarted = true
                    }
                }

            Spacer()

            Text("Time Left: \(timeLeft)")
                .font(.title2)
                .padding(.bottom, 40)
        }
        // Modern, safe way to handle a countdown loop in SwiftUI
        .task(id: gameStarted) {
            guard gameStarted else { return }
            
            while timeLeft > 0 {
                // Try to sleep for 1 second
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                timeLeft -= 1
            }
        }
    }
}

#Preview {
    ContentView()
}
