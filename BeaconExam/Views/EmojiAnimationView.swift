//
//  EmojiAnimationView.swift
//  BeaconExam
//
//  Created by Student 84 on 06/11/2025.
//

import SwiftUI

struct EmojiAnimationView: View {
    
    let categoryText: String // dette er categoriene resturanter etc
    
    var body: some View {
        if categoryText == "Kafeer" {
            EmojiKafeeView()
        } else if categoryText == "Hoteller" {
            EmojiHotellView()
        } else {
            EmojiResturantView()
            
        }
    }
}

struct EmojiKafeeView: View {
    @State private var steam = false
    
    var body: some View {
        ZStack {
            Text("☕️")
                .font(.system(size: 50))
            
            ForEach(0..<3) { i in
                Text("💨")
                    .offset(y: steam ? -50 : 0)
                    .opacity(steam ? 0 : 1)
                    .animation(
                        .easeInOut(duration: 1.0)
                        .repeatForever(autoreverses: false)
                        .delay(Double(i) * 0.25), value: steam)
                }
            .onAppear {
                steam = true }
                    
            }
        }
    }

struct EmojiHotellView: View {
    @State private var scale: CGFloat = 0.5
    
    var body: some View {
        Text("🏨")
            .font(.system(size: 50))
            .scaleEffect(scale)
            .onAppear {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.5)) {
                    scale = 1
                }
            }
        }
    }

struct EmojiResturantView: View {
    @State private var rotation = false
    
    var body: some View {
        Text("🍽️")
            .font(.system(size: 50))
            .rotationEffect(.degrees(rotation ? 360 : 0))
            .animation(
                .easeInOut(duration: 1.0), value: rotation)
            .onAppear {
                rotation = true}
        }
    
    }
