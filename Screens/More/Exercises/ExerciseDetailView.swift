//
//  ExerciseDetailView.swift
//  Pryme
//
//  Created by Denis on 20.09.2026.
//

import SwiftUI
import SwiftData

struct ExerciseDetailView: View {
    let exercise: Exercise
    
    @State private var name: String
    @State private var showDeleteConfirmation = false
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @Query private var exercises: [Exercise]
    
    var body: some View {
        Form {
            Text("Exercise")
                .listTitleStyle()
            
            Section("Name") {
                TextField("Exercise name", text: $name)
                    .frame(minHeight: 52)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .foregroundStyle(Color("PrymeTextPrimary"))
            }
            .listRowBackground(Color("PrymeItem"))
            
            Section("Muscle group") {
                Label(exercise.muscleGroupRawValue, systemImage: "dumbbell")
                    .frame(minHeight: 52)
                    .foregroundStyle(Color("PrymeTextPrimary"))
            }
            .listRowBackground(Color("PrymeItem"))
            
            
            Section {
                Button(role: .destructive) {
                    showDeleteConfirmation = true
                } label: {
                    Label("Delete exercise", systemImage: "trash")
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, minHeight: 52)
                }
            }
            .listRowBackground(Color("PrymeItem"))
        }
        .scrollContentBackground(.hidden)
        .background(Color("PrymeBackground"))
        .navigationBarTitleDisplayMode(.inline)
        .alert("Delete exercise?", isPresented: $showDeleteConfirmation) {
            Button("Cancel", role: .cancel) { }

            Button("Delete", role: .destructive) {
                modelContext.delete(exercise)
                dismiss()
            }
        } message: {
            Text("“\(exercise.name)” will be permanently deleted.")
        }
        .safeAreaInset(edge: .bottom) {
            PrimaryButton(title: "Save changes") {
                exercise.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
                dismiss()
            }
            .disabled(
                name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                nameAlreadyExists
            )
            .opacity(
                name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                nameAlreadyExists ? 0.4 : 1
            )
            .font(.body.weight(.semibold))
            .frame(maxWidth: .infinity, minHeight: 64)
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
            .background(Color("PrymeBackground"))
        }
    }
    
    init(exercise: Exercise) {
        self.exercise = exercise
        _name = State(initialValue: exercise.name)
    }
    
    private var nameAlreadyExists: Bool {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)

        return exercises.contains { otherExercise in
            otherExercise.id != exercise.id &&
            otherExercise.name.caseInsensitiveCompare(trimmedName) == .orderedSame
        }
    }
}
