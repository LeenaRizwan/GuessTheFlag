//
//  ContentView.swift
//  GuesstheFlag
//
//  Created by Leena Rizwan on 30/03/2026.
//

import SwiftUI

struct ContentView: View {
    @State var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State var correctAnswer = Int.random(in: 0...2)
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score : Int = 0
    @State private var round : Int = 1
    @State private var gameComplete: Bool = false
    @State private var gameCompleteTitle: String = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .black], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack (spacing: 30) {
                VStack {
                    Text("Round \(round)")
                        .foregroundStyle(.white)
                        .font(.largeTitle.weight(.heavy))
                        .underline()
                        .padding(.bottom, 50)
                    Text("Tap the flag of")
                    Text(countries[correctAnswer])
                }.foregroundStyle(.white)
                    .font(.title.weight(.heavy))
                ForEach(0..<3) {number in
                    Button {
                        flagTapped(number)
                    } label : {
                        Image(countries[number])
                    }.clipShape(.capsule)
                        .shadow(radius: 5)
                }
                Text ("Your Score is \(score)")
                .foregroundStyle(.white)
                        .font(.largeTitle.weight(.heavy))
            }
        }.alert (scoreTitle, isPresented: $showingScore) {
            Button ("Continue", action: askNewQ) }
        .alert(gameCompleteTitle, isPresented: $gameComplete) {
            Button ("Play Again", action: newGame)
        }
            
    }
    
    func flagTapped (_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct, well done!"
            score = score + 1
        }
        else {
            scoreTitle = "Wrong! That was the flag of \(countries[number])!"
        }
        showingScore = true
        round = round + 1
        if round == 9 {
            gameCompleteTitle = "Game complete! Your score was \(score)!"
            gameComplete = true
        }
    }
    
    func askNewQ () {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func newGame () {
        round = 1
        score = 0
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
}

#Preview {
    ContentView()
}
