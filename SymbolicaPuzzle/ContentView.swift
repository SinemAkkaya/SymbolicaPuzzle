//
//  ContentView.swift
//  SymbolicaPuzzle
//
//  IOS Game Created by Sinem Akkaya on 15.10.2025. :) 👩🏻‍💻
//

import SwiftUI

struct ContentView: View {
    let correctSymbols: [Color] = [.red, .blue, .green, .yellow]
    @State var symbols: [Color] = [.red, .blue, .green, .yellow]
    @State private var firstSelection: Color? = nil
    var isGameWon: Bool{
        return symbols == correctSymbols
    }
    var body: some View {
        
        VStack{
            Spacer()
        ZStack{
            HStack {
                ForEach(symbols, id: \.self) { anlikRenk in
                    Image(systemName: "circle.fill")
                        .foregroundStyle(anlikRenk)
                        .font(.largeTitle)
                        .padding()
                        .background(.gray.opacity(0.2))
                        .cornerRadius(10)
                        .scaleEffect(firstSelection == anlikRenk ? 1.2 : 1.0)
                        .animation(.spring, value: firstSelection)
                        .onTapGesture {
                            if firstSelection == nil{
                                firstSelection = anlikRenk
                            } else {
                                if let firstIndex = symbols.firstIndex(of: firstSelection!),
                                   let secondIndex = symbols.firstIndex(of: anlikRenk) {
                                    symbols.swapAt(firstIndex, secondIndex)
                                }
                                firstSelection = nil
                                print("Did you win? \(isGameWon)")
                            }
                            
                        }
                }
                
            }
            .onAppear{
                symbols.shuffle()
            }
            if isGameWon {
                Text("🐈🎉🐈Congratulations!🐈🎉🐈You won!🐈🎉🐈")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                    .foregroundColor(.white)
                    .padding()
                    .background(.green)
                    .cornerRadius(15)
                    .shadow(radius: 5)
            }
            
            
            
        }
            Spacer()
            Button("Restart") {
                symbols.shuffle()
            }
            .font(.title2)
            .fontWeight(.bold)
            .padding()
            .background(.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
            
    }
    }
}


#Preview {
    ContentView()
}
