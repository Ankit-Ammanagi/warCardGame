//
//  ContentView.swift
//  warCardGame
//
//  Created by Ankit Ammanagi on 01/06/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            Color(.black)
                .ignoresSafeArea()
            
            VStack{
                Image("testImage")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .cornerRadius(20)
                    .padding(10)
                
                Text("This is test Image")
                    .foregroundColor(.white)
                    .font(.largeTitle)
                    .fontWeight(.heavy)
                    .italic()
            }
        }
    }
}

#Preview {
    ContentView()
}
