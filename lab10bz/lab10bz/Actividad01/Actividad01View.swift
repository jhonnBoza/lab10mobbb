//
//  Actividad01View.swift
//  lab10bz
//

import SwiftUI

struct Actividad01View: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Actividad 01")
                .font(.title2.bold())
            Text("UIViewController de UIKit embebido en SwiftUI")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            MiViewControllerRepresentable()
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            Spacer(minLength: 8)

            VStack(spacing: 12) {
                Text("Vista SwiftUI abajo")
                    .font(.headline)
                Text("")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding()
    }
}
