//
//  ContentView.swift
//  WhyNotTrySport
//
//  Created by Olibo moni on 23/10/2025.
//

import SwiftUI

struct ContentView: View {
    
    var activities = ["Run", "Walk", "Basketball", "Baseball", "Bowling", "Boxing", "Cricket", "Fishing", "Climbing", "Rugby", "Yoga", "Wrestling", "Taichi", "Tennis", "Volleyball", "Surfing", "Squash", "Softball", "Racquetball", "Archery"]
    
    @State private var colors: [Color] = [.red, .blue, .green, .pink, .gray, .yellow, .orange, .brown, .purple, .black, .indigo, .mint]
    
    @State private var selected = "Baseball"
    @State private var id = 1
    
    var body: some View {
        
        VStack {
            Text("Why Not Try ...")
                .font(.largeTitle)
                .bold()
            
            VStack{
                Circle()
                    .fill(colors.randomElement()!)
                    .padding()
                    .overlay {
                        
                        Image(systemName: "figure.\(selected.lowercased())")
                            .font(.system(size: 144, weight: .bold, design: .default))
                            .foregroundStyle(.white)
                    }
                Text(selected + "!")
                    .font(.title)
            }
            .transition(.slide)
            .id(id)
            
            Button("Try Again") {
                withAnimation(.easeInOut(duration: 1)) {
                    selected = activities.randomElement() ?? "Baseball"
                    id += 1
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ContentView()
}
