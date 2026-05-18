//
//  MainMenuViewController.swift
//  lab10bz
//

import UIKit

struct LabExercise {
    let title: String
    let subtitle: String
}

final class MainMenuViewController: UITableViewController {

    private let exercises: [LabExercise] = [
        LabExercise(
            title: "Actividad 01",
            subtitle: "UIViewController de UIKit dentro de SwiftUI"
        ),
        LabExercise(
            title: "Actividad 02",
            subtitle: "Mapa interactivo (MapKit) en SwiftUI"
        ),
        LabExercise(
            title: "Actividad 03",
            subtitle: "Vista SwiftUI dentro de UIKit (UIHostingController)"
        ),
        LabExercise(
            title: "Actividad 04",
            subtitle: "Menú SwiftUI + cálculos financieros"
        )
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Lab 10 — UIKit + SwiftUI"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        exercises.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let exercise = exercises[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = exercise.title
        content.secondaryText = exercise.subtitle
        content.secondaryTextProperties.numberOfLines = 2
        cell.contentConfiguration = content
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let viewController: UIViewController
        switch indexPath.row {
        case 0:
            viewController = Actividad01HostingController()
        case 1:
            viewController = Actividad02HostingController()
        case 2:
            viewController = Actividad03ViewController()
        case 3:
            viewController = Actividad04ViewController()
        default:
            return
        }

        navigationController?.pushViewController(viewController, animated: true)
    }
}
