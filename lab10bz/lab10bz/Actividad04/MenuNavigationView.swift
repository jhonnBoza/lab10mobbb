//
//  MenuNavigationView.swift
//  lab10bz
//

import SwiftUI

struct MenuNavigationView: View {

    var onVista1: () -> Void
    var onVista2: () -> Void
    var onVista3: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Text("Menú principal")
                .font(.title.bold())

            Text("Selecciona una vista para el ejercicio")
                .foregroundStyle(.secondary)

            Menu {
                Button("Vista 1 — Operación sencilla") {
                    onVista1()
                }
                Button("Vista 2 — Interés compuesto") {
                    onVista2()
                }
                Button("Vista 3 — Simulador de préstamo") {
                    onVista3()
                }
            } label: {
                Label("Abrir menú de vistas", systemImage: "list.bullet")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.accentColor.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
    }
}
