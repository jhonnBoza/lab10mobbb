//
//  Vista3ViewController.swift
//  lab10bz
//

import UIKit

final class Vista3ViewController: UIViewController {

    private let montoField = UITextField()
    private let tasaField = UITextField()
    private let plazoField = UITextField()
    private let resultadoLabel = UILabel()
    private let calcularButton = UIButton(type: .system)
    private let volverButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Vista 3"
        view.backgroundColor = UIColor(red: 1.0, green: 0.95, blue: 0.90, alpha: 1.0)
        configureUI()
    }

    private func configureUI() {
        let titulo = makeLabel("Simulador de préstamo (Perú)", font: .boldSystemFont(ofSize: 18))
        configureField(montoField, placeholder: "Monto del préstamo (S/)")
        configureField(tasaField, placeholder: "TEA anual (%)")
        configureField(plazoField, placeholder: "Plazo en meses", keyboard: .numberPad)

        resultadoLabel.text = "Cuota mensual: —"
        resultadoLabel.textAlignment = .center
        resultadoLabel.numberOfLines = 0
        resultadoLabel.font = .preferredFont(forTextStyle: .body)

        calcularButton.setTitle("Simular préstamo", for: .normal)
        calcularButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        calcularButton.addTarget(self, action: #selector(calcular), for: .touchUpInside)

        volverButton.setTitle("← Volver al menú", for: .normal)
        volverButton.addTarget(self, action: #selector(volverAlMenu), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titulo, montoField, tasaField, plazoField, calcularButton, resultadoLabel, volverButton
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
            let monto = Double(montoField.text ?? ""),
            let tasa = Double(tasaField.text ?? ""),
            let plazo = Int(plazoField.text ?? ""),
            monto > 0, tasa >= 0, plazo > 0
        else {
            resultadoLabel.text = "Completa los datos con valores válidos"
            return
        }

        let n = Double(plazo)
        let i = tasa / 12 / 100

        let cuota: Double
        if i == 0 {
            cuota = monto / n
        } else {
            let factor = pow(1 + i, n)
            cuota = monto * (i * factor) / (factor - 1)
        }

        let montoTotal = cuota * n
        let interesTotal = montoTotal - monto

        resultadoLabel.text = String(
            format: """
            Cuota mensual: S/ %.2f
            Monto total a pagar: S/ %.2f
            Interés total: S/ %.2f
            """,
            cuota, montoTotal, interesTotal
        )
    }

    @objc private func volverAlMenu() {
        navigationController?.popViewController(animated: true)
    }

    private func configureField(_ field: UITextField, placeholder: String, keyboard: UIKeyboardType = .decimalPad) {
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.keyboardType = keyboard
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
