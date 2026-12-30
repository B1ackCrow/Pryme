//
//  ExcercisesGroupView.swift
//  Pryme
//
//  Created by Denis on 13.09.2026.
//

import SwiftUI
import SwiftData

struct ExerciseGroupView: View {
    let group: MuscleGroup
    
    @Query(sort: \Exercise.name) private var exercises: [Exercise]
    
    private var groupExercises: [Exercise] {
        exercises.filter { exercise in
            exercise.muscleGroup == group
        }
    }
    
    var body: some View {
        List {
            VStack(alignment: .leading, spacing: 10) {
                Text(group.rawValue)
                    .listTitleStyle()

                Text("Build your exercise library.")
                    .font(.subheadline)
                    .foregroundStyle(Color("PrymeTextPrimary").opacity(0.6))
            }
            .padding(.bottom, 8)
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
            .listRowSeparator(.hidden)

            if groupExercises.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "dumbbell")
                        .font(.system(size: 32, weight: .light))
                        .foregroundStyle(Color("PrymePrimary"))
                        .frame(width: 80, height: 80)
                        .background(Color("PrymePrimary").opacity(0.08), in: Circle())

                    Text("No exercises yet")
                        .font(.title3.weight(.semibold))

                    Text("Add your first exercise for \(group.rawValue.lowercased()) to get started.")
                        .font(.subheadline)
                        .foregroundStyle(Color("PrymeTextPrimary").opacity(0.6))
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .foregroundStyle(Color("PrymeTextPrimary"))
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                .padding(.vertical, 36)
                .listRowBackground(Color("PrymeItem"))
                .listRowSeparator(.hidden)
            } else {
                Section {
                    ForEach(groupExercises) { exercise in
                        NavigationLink {
                            ExerciseDetailView(exercise: exercise)
                        } label: {
                            HStack(spacing: 16) {
                                Image(systemName: "dumbbell")
                                    .font(.body)
                                    .foregroundStyle(Color("PrymePrimary"))
                                    .frame(width: 40, height: 40)
                                    .background(Color("PrymePrimary").opacity(0.08), in: RoundedRectangle(cornerRadius: 12))

                                Text(exercise.name)
                                    .font(.body.weight(.medium))
                                    .foregroundStyle(Color("PrymeTextPrimary"))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(.vertical, 10)
                        }
                        .listRowBackground(Color("PrymeItem"))
                        .listRowSeparatorTint(Color("PrymeTextPrimary").opacity(0.12))
                    }
                } header: {
                    Text("\(groupExercises.count) \(groupExercises.count == 1 ? "exercise" : "exercises")")
                        .foregroundStyle(Color("PrymeTextPrimary").opacity(0.6))
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color("PrymeBackground"))
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            NavigationLink {
                CreateExerciseView(muscleGroup: group)
            } label: {
                Label("Create exercise", systemImage: "plus")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Color("PrymeDarkTextPrimary"))
                    .frame(maxWidth: .infinity, minHeight: 64)
                    .background(Color("PrymePrimary"), in: Capsule())
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
            .background(Color("PrymeBackground"))
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseGroupView(group: .chest)
    }
    .modelContainer(for: Exercise.self, inMemory: true)
}
