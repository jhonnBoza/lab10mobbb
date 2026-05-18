//
//  MiSwiftUIView.swift
//  lab10bz
//

import SwiftUI

struct MiSwiftUIView: View {

    @State private var activo = false
    @State private var mensaje = "Presiona el botón"

    var body: some View {
        VStack(spacing: 20) {
            Text("Vista SwiftUI en UIKit")
                .font(.title2.bold())

            Text(mensaje)
                .multilineTextAlignment(.center)

            Toggle("Modo activo", isOn: $activo)
                .padding(.horizontal)

            Button("Mostrar estado") {
                mensaje = activo ? "Toggle activado" : "Toggle desactivado"
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
