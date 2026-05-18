//
//  Actividad04ViewController.swift
//  lab10bz
//

import SwiftUI
import UIKit

final class Actividad04ViewController: UIViewController {

    private var hostingController: UIHostingController<MenuNavigationView>?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Actividad 04"
        view.backgroundColor = .systemBackground
        embedMenu()
    }

    private func embedMenu() {
        let menuView = MenuNavigationView(
            onVista1: { [weak self] in self?.openVista(Vista1ViewController()) },
            onVista2: { [weak self] in self?.openVista(Vista2ViewController()) },
            onVista3: { [weak self] in self?.openVista(Vista3ViewController()) }
        )

        let hosting = UIHostingController(rootView: menuView)
        hostingController = hosting
        addChild(hosting)
        hosting.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(hosting.view)
        hosting.didMove(toParent: self)

        NSLayoutConstraint.activate([
            hosting.view.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            hosting.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            hosting.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hosting.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    private func openVista(_ viewController: UIViewController) {
        navigationController?.pushViewController(viewController, animated: true)
    }
}
