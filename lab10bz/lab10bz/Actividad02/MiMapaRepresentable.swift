//
//  MiMapaRepresentable.swift
//  lab10bz
//

import SwiftUI

struct MiMapaRepresentable: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> MiMapaViewController {
        MiMapaViewController()
    }

    func updateUIViewController(_ uiViewController: MiMapaViewController, context: Context) {}
}
