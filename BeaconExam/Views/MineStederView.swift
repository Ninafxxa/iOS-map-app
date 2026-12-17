//
//  MineStederView.swift
//  BeaconExam
//
//  Created by Student 84 on 24/10/2025.
//

import SwiftUI

struct MineStederView: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("Mine steder")
                .font(.largeTitle)
                .foregroundStyle(.orange)
                .padding(8)
        
            
            Image(systemName: "star.fill")
                .font(.largeTitle)
                .foregroundStyle(.orange)
        }
        .padding()
        .navigationTitle("Mine steder")
    }
}

#Preview {
    MineStederView()
}
