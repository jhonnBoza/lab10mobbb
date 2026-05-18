//
//  Actividad02View.swift
//  lab10bz
//

import SwiftUI

struct Actividad02View: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("Actividad 02")
                .font(.title2.bold())
            Text("Mapa de Apple Maps (MapKit) en SwiftUI")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            MiMapaRepresentable()
                .frame(minHeight: 280)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            Spacer(minLength: 8)

            VStack(spacing: 8) {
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
