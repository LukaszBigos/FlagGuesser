//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Luki on 24/02/2026.
//

import SwiftUI

struct LargeBlueTitle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.largeTitle)
            .foregroundColor(.blue)
    }
}

extension View {
    func largeBlueTitle() -> some View {
        self.modifier(LargeBlueTitle())
        
    }
}

struct ContentView: View {
    
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Russia", "Spain", "UK", "US"].shuffled()
    
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var questionsNumber = 1
    @State private var gameOver = false
    
    var body: some View {
        ZStack {
            RadialGradient(stops:[
                .init(color: Color(red: 0.1, green: 0.3, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.8, green: 0.3, blue: 0.35), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                Text("Guess the flag")
                    .foregroundStyle(.white)
                                .font(.title.bold())
                VStack(spacing: 15) {
                    VStack {
                    Text("Tap the flag of")
                        .foregroundStyle(.secondary)
                        .font(.subheadline.weight(.heavy))
                    Text(countries[correctAnswer])
                        .largeBlueTitle()
                }
                    
                    ForEach(0 ..< 3) { number in
                        Button {
                            flagTappped(number)
                        } label: {
                            FlagImage(imageName: countries[number])
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Spacer()
                Spacer()
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Text("Question \(questionsNumber) of 3")
                    .foregroundStyle(.white)
                    
                Spacer()
            }
            .padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button(gameOver ? "Restart" : "Continue", action: askQuestion)
        } message: {
            Text(gameOver ? "Your score is \(score)" : "")
        }
    }
    
    func restartGame() {
        score = 0
        questionsNumber = 1
        gameOver = false
        askQuestion()
    }
    
    func flagTappped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
            
        } else {
            scoreTitle = "Wrong! That's the flag of \(countries[number])"
            score -= 1
        }
        if questionsNumber == 3 {
            scoreTitle = "Game Over"
            gameOver = true
            showingScore = true
        } else {
            questionsNumber += 1
            showingScore = true
        }    }
    
    func askQuestion() {
        if gameOver {
              restartGame()
              return
          }
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
}

#Preview {
    ContentView()
}
