//
//  DefaultExercises.swift
//  Pryme
//
//  Created by Denis on 05.10.2026.
//

import Foundation
import SwiftData

@MainActor
enum DefaultExercises {
    private static let seededKey = "defaultExercisesSeeded"

    private static let items: [(String, MuscleGroup)] = [
        ("Bench Press", .chest),
        ("Incline Dumbbell Press", .chest),
        ("Chest Fly", .chest),

        ("Lat Pulldown", .back),
        ("Seated Cable Row", .back),
        ("Pull-Up", .back),

        ("Overhead Press", .shoulders),
        ("Lateral Raise", .shoulders),
        ("Reverse Fly", .shoulders),

        ("Barbell Curl", .biceps),
        ("Hammer Curl", .biceps),

        ("Triceps Pushdown", .triceps),
        ("Overhead Triceps Extension", .triceps),

        ("Wrist Curl", .forearms),
        ("Reverse Wrist Curl", .forearms),

        ("Crunch", .core),
        ("Hanging Knee Raise", .core),

        ("Hip Thrust", .glutes),
        ("Glute Bridge", .glutes),

        ("Squat", .quadriceps),
        ("Leg Press", .quadriceps),
        ("Leg Extension", .quadriceps),

        ("Romanian Deadlift", .hamstrings),
        ("Leg Curl", .hamstrings),

        ("Standing Calf Raise", .calves),
        ("Seated Calf Raise", .calves)
    ]

    static func seedIfNeeded(in container: ModelContainer) throws {
        guard !UserDefaults.standard.bool(forKey: seededKey) else {
            return
        }

        let context = ModelContext(container)
        let existing = try context.fetch(FetchDescriptor<Exercise>())

        for (name, group) in items {
            let alreadyExists = existing.contains {
                $0.name.trimmingCharacters(in: .whitespacesAndNewlines)
                    .caseInsensitiveCompare(name) == .orderedSame
            }

            if !alreadyExists {
                context.insert(Exercise(name: name, muscleGroup: group))
            }
        }

        try context.save()
        UserDefaults.standard.set(true, forKey: seededKey)
    }
}
