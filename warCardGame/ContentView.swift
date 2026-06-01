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
            Color(.systemMint)
                .ignoresSafeArea()
            
            VStack{
                Image("testImage")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 250)
                    .cornerRadius(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.black.opacity(0.5), lineWidth: 1)
                    )
                
                HStack{
                    Text("Image")
                        .font(.title)
                        .fontWeight(.heavy)
                    
                    Spacer()
                    
                    VStack{
                        HStack(spacing: 2){
                            Image(systemName: "star.fill")
                            Image(systemName: "star.fill")
                            Image(systemName: "star.fill")
                            Image(systemName: "star.fill")
                            Image(systemName: "star.leadinghalf.filled")
                        }
                        .font(.caption)
                     
                        
                        Text("reviews(178)")
                            .font(.caption)
                    }
                    .foregroundColor(.orange)
                }.padding(.bottom, 5)
                
                Text("This is test product do not buy it.This is test product do not buy it.This is test product do not buy it.This is test product do not buy it.This is test product do not buy it.")
                    .font(.title3)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(.white)
                    .shadow(color: .black.opacity(0.5),radius: 10)
            )
            .padding()
            
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
