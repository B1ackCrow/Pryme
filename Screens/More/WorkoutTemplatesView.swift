//
//  WorkoutTemplatesView.swift
//  Pryme
//
//  Created by Denis on 13.09.2026.
//
import SwiftUI

struct WorkoutTemplatesView: View {
    var body: some View {
        Text("Workout templates")
            .foregroundStyle(Color("PrymeTextPrimary"))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("PrymeBackground"))
            .toolbar(.hidden, for: .tabBar)
    }
}
