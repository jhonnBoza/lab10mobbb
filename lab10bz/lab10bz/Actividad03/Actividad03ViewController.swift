//
//  Actividad03ViewController.swift
//  lab10bz
//

import SwiftUI
import UIKit

final class Actividad03ViewController: UIViewController {

    private let tituloLabel = UILabel()
    private let descripcionLabel = UILabel()
    private var swiftUIHosting: UIHostingController<MiSwiftUIView>?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Actividad 03"
        view.backgroundColor = .systemGroupedBackground
        configureUIKitSection()
        embedSwiftUIViewBelow()
    }

    private func configureUIKitSection() {
        tituloLabel.text = "Sección UIKit (arriba)"
        tituloLabel.font = .boldSystemFont(ofSize: 22)
        tituloLabel.textAlignment = .center

        descripcionLabel.text = "Abajo se muestra la vista SwiftUI con UIHostingController"
        descripcionLabel.font = .preferredFont(forTextStyle: .subheadline)
        descripcionLabel.textColor = .secondaryLabel
        descripcionLabel.textAlignment = .center
        descripcionLabel.numberOfLines = 0

        let uikitPanel = UIView()
        uikitPanel.backgroundColor = .secondarySystemGroupedBackground
        uikitPanel.layer.cornerRadius = 12
        uikitPanel.translatesAutoresizingMaskIntoConstraints = false

        tituloLabel.translatesAutoresizingMaskIntoConstraints = false
        descripcionLabel.translatesAutoresizingMaskIntoConstraints = false
        uikitPanel.addSubview(tituloLabel)
        uikitPanel.addSubview(descripcionLabel)
        view.addSubview(uikitPanel)

        NSLayoutConstraint.activate([
            uikitPanel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            uikitPanel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            uikitPanel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),

            tituloLabel.topAnchor.constraint(equalTo: uikitPanel.topAnchor, constant: 16),
            tituloLabel.leadingAnchor.constraint(equalTo: uikitPanel.leadingAnchor, constant: 16),
            tituloLabel.trailingAnchor.constraint(equalTo: uikitPanel.trailingAnchor, constant: -16),

            descripcionLabel.topAnchor.constraint(equalTo: tituloLabel.bottomAnchor, constant: 8),
            descripcionLabel.leadingAnchor.constraint(equalTo: uikitPanel.leadingAnchor, constant: 16),
            descripcionLabel.trailingAnchor.constraint(equalTo: uikitPanel.trailingAnchor, constant: -16),
            descripcionLabel.bottomAnchor.constraint(equalTo: uikitPanel.bottomAnchor, constant: -16)
        ])

        uikitPanel.tag = 100
    }

    private func embedSwiftUIViewBelow() {
        guard let uikitPanel = view.viewWithTag(100) else { return }

        let hosting = UIHostingController(rootView: MiSwiftUIView())
        swiftUIHosting = hosting
        addChild(hosting)

        let swiftPanel = UIView()
        swiftPanel.backgroundColor = .systemBackground
        swiftPanel.layer.cornerRadius = 12
        swiftPanel.layer.borderWidth = 1
        swiftPanel.layer.borderColor = UIColor.separator.cgColor
        swiftPanel.translatesAutoresizingMaskIntoConstraints = false

        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        swiftPanel.addSubview(hosting.view)
        view.addSubview(swiftPanel)

        hosting.didMove(toParent: self)

        NSLayoutConstraint.activate([
            swiftPanel.topAnchor.constraint(equalTo: uikitPanel.bottomAnchor, constant: 16),
            swiftPanel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            swiftPanel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            swiftPanel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),

            hosting.view.topAnchor.constraint(equalTo: swiftPanel.topAnchor),
            hosting.view.leadingAnchor.constraint(equalTo: swiftPanel.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: swiftPanel.trailingAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: swiftPanel.bottomAnchor)
        ])
    }
}
