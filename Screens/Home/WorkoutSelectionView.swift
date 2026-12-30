//
//  WorkoutTemplatesView.swift
//  Pryme
//
//  Created by Denis on 05.10.2026.
//

import SwiftUI

struct WorkoutSelectionView: View {
    // Временно, для проверки оформления.
    private let templates = [
        "Back + Biceps",
        "Chest + Triceps",
        "Legs + Shoulders"
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(templates, id: \.self) { name in
                    Button {
                        // Здесь подключим запуск по шаблону.
                    } label: {
                        HStack(spacing: 16) {
                            Image(systemName: "dumbbell")
                                .font(.title2)
                                .foregroundStyle(
                                    Color("PrymePrimary").opacity(0.8)
                                )
                                .frame(width: 60, height: 60)
                                .background(
                                    Color("PrymePrimary").opacity(0.05),
                                    in: RoundedRectangle(cornerRadius: 18)
                                )

                            Text(name)
                                .font(.title3)
                                .multilineTextAlignment(.leading)

                            Spacer(minLength: 0)

                            Image(systemName: "chevron.right")
                                .font(.body.weight(.medium))
                                .foregroundStyle(
                                    Color("PrymeTextPrimary").opacity(0.5)
                                )
                        }
                        .foregroundStyle(Color("PrymeTextPrimary"))
                        .padding(16)
                        .frame(maxWidth: .infinity, minHeight: 96)
                        .background(
                            Color("PrymeItem"),
                            in: RoundedRectangle(cornerRadius: 24)
                        )
                    }
                    .buttonStyle(.plain)
                }

                Button {
                    // Здесь подключим создание шаблона.
                } label: {
                    HStack(spacing: 8) {
                        Text("Create new template")
                        Image(systemName: "plus")
                    }
                    .font(.title3)
                    .foregroundStyle(Color("PrymeTextPrimary"))
                    .frame(maxWidth: .infinity, minHeight: 88)
                    .background(
                        Color("PrymePrimary").opacity(0.09),
                        in: RoundedRectangle(cornerRadius: 24)
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 24)
            .padding(.top, 28)
            .padding(.bottom, 20)
        }
        .background(Color("PrymeBackground"))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Templates")
                    .font(.title2.weight(.semibold))
                    .tracking(3)
                    .foregroundStyle(Color("PrymeTextPrimary"))
            }
        }
        .toolbar(.hidden, for: .tabBar)
        .safeAreaInset(edge: .bottom) {
            PrimaryButton(title: "Start empty workout") {
                // Здесь подключим пустую тренировку.
            }
            .font(.title3.weight(.semibold))
            .padding(.horizontal, 24)
            .padding(.top, 12)
            .padding(.bottom, 16)
            .background(Color("PrymeBackground"))
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutSelectionView()
    }
    .tint(Color("PrymePrimary"))
    .preferredColorScheme(.dark)
}
