//
//  CreateExerciseView.swift
//  Pryme
//
//  Created by Denis on 15.09.2026.
//

import SwiftUI
import SwiftData

struct CreateExerciseView: View {
    let muscleGroup: MuscleGroup
    
    @State private var name = ""
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @Query private var exercises: [Exercise]
    
    var body: some View {
        Form {
            Text("New exercise")
                .listTitleStyle()
            
            Section {
                TextField("Exercise name", text: $name)
                    .frame(minHeight: 52)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .foregroundStyle(Color("PrymeTextPrimary"))
            } header: {
                Text("Name")
            } footer: {
                if nameAlreadyExists {
                    Text("Exercise with this name already exists")
                        .foregroundStyle(.red)
                }
            }
            .listRowBackground(Color("PrymeItem"))

            Section("Muscle group") {
                Label(muscleGroup.rawValue, systemImage: "dumbbell")
                    .frame(minHeight: 52)
                    .foregroundStyle(Color("PrymeTextPrimary"))
            }
            .listRowBackground(Color("PrymeItem"))
        }
        .scrollContentBackground(.hidden)
        .background(Color("PrymeBackground"))
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            PrimaryButton(title: "Create exercise") {
                let exercise = Exercise(
                    name: name.trimmingCharacters(in: .whitespacesAndNewlines),
                    muscleGroup: muscleGroup
                )

                modelContext.insert(exercise)
                dismiss()
            }
            .font(.body.weight(.semibold))
            .disabled(!canSave)
            .opacity(canSave ? 1 : 0.4)
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
            .background(Color("PrymeBackground"))
        }
    }
    
    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !nameAlreadyExists
    }
    
    private var nameAlreadyExists: Bool {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty else {
            return false
        }
        
        return exercises.contains { exercise in
            exercise.name.caseInsensitiveCompare(trimmedName) == .orderedSame
        }
    }
    
}
