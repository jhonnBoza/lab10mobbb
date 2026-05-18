//
//  MiViewControllerRepresentable.swift
//  lab10bz
//

import SwiftUI

struct MiViewControllerRepresentable: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> MiViewController {
        MiViewController()
    }

    func updateUIViewController(_ uiViewController: MiViewController, context: Context) {}
}
