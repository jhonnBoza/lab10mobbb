//
//  Vista1ViewController.swift
//  lab10bz
//

import UIKit

final class Vista1ViewController: UIViewController {

    private let numeroAField = UITextField()
    private let numeroBField = UITextField()
    private let resultadoLabel = UILabel()
    private let calcularButton = UIButton(type: .system)
    private let volverButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Vista 1"
        view.backgroundColor = UIColor(red: 0.90, green: 0.96, blue: 1.0, alpha: 1.0)
        configureUI()
    }

    private func configureUI() {
        let titulo = makeLabel("Operación sencilla: suma de dos números", font: .boldSystemFont(ofSize: 18))
        configureField(numeroAField, placeholder: "Número A")
        configureField(numeroBField, placeholder: "Número B")

        resultadoLabel.text = "Resultado: —"
        resultadoLabel.textAlignment = .center
        resultadoLabel.numberOfLines = 0
        resultadoLabel.font = .preferredFont(forTextStyle: .title3)

        calcularButton.setTitle("Calcular suma", for: .normal)
        calcularButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        calcularButton.addTarget(self, action: #selector(calcular), for: .touchUpInside)

        volverButton.setTitle("← Volver al menú", for: .normal)
        volverButton.addTarget(self, action: #selector(volverAlMenu), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titulo, numeroAField, numeroBField, calcularButton, resultadoLabel, volverButton
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @objc private func calcular() {
        guard
            let a = Double(numeroAField.text ?? ""),
            let b = Double(numeroBField.text ?? "")
        else {
            resultadoLabel.text = "Ingresa valores numéricos válidos"
            return
        }
        let total = a + b
        resultadoLabel.text = String(format: "Resultado: %.2f", total)
    }

    @objc private func volverAlMenu() {
        navigationController?.popViewController(animated: true)
    }

    private func configureField(_ field: UITextField, placeholder: String) {
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.keyboardType = .decimalPad
        field.heightAnchor.constraint(equalToConstant: 44).isActive = true
    }

    private func makeLabel(_ text: String, font: UIFont) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = font
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }
}
