//
//  ContentView.swift
//  warCardGame
//
//  Created by Ankit Ammanagi on 01/06/26.
//

import SwiftUI

struct ContentView: View {
    
    func build(){
        let playerVal:UInt8 = UInt8.random(in: 2...14);
        let cpuVal:UInt8 = UInt8.random(in: 2...14);
        
        playerCard = "card" + String(playerVal)
        cpuCard = "card" + String(cpuVal)
        
        if(playerVal > cpuVal){
            playerScore += 1
        }
        else if(playerVal < cpuVal){
            cpuScore += 1;
        }
    }
    
    @State var playerCard:String = "card2"
    @State var cpuCard:String = "card3"
    
    @State var playerScore:UInt8 = 0
    @State var cpuScore:UInt8 = 0
    
    var body: some View {
        ZStack{
            Image("background-plain")
            
            VStack(spacing: 70) {
//                Spacer()
                
                Image("logo")
                
//                Spacer()
                
                HStack{
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
//                Spacer()
                
//                Image("button")
                Button{
                    build()
                } label:{
                    Image("button")
                }
                
//                Spacer()
                
                HStack{
                    Spacer()
                    VStack{
                        Text("Player")
                            .padding(.bottom, 10)
                        
                        Text(String(playerScore))
                            .font(.title)
                    }
                    Spacer()
                    VStack{
                        Text("CPU")
                            .padding(.bottom, 10)
                        
                        Text(String(cpuScore))
                            .font(.title)
                    }
                 
                    Spacer()
                }
                .foregroundColor(.white)
                .fontWeight(.bold)
                
//                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
