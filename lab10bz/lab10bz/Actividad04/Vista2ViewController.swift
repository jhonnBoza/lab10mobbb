//
//  Vista2ViewController.swift
//  lab10bz
//

import UIKit

final class Vista2ViewController: UIViewController {

    private let capitalField = UITextField()
    private let tasaField = UITextField()
    private let anosField = UITextField()
    private let resultadoLabel = UILabel()
    private let calcularButton = UIButton(type: .system)
    private let volverButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Vista 2"
        view.backgroundColor = UIColor(red: 0.93, green: 1.0, blue: 0.93, alpha: 1.0)
        configureUI()
    }

    private func configureUI() {
        let titulo = makeLabel("Interés compuesto", font: .boldSystemFont(ofSize: 18))
        configureField(capitalField, placeholder: "Monto inicial (capital)")
        configureField(tasaField, placeholder: "Tasa de interés anual (%)")
        configureField(anosField, placeholder: "Número de años", keyboard: .numberPad)

        resultadoLabel.text = "Monto final: —"
        resultadoLabel.textAlignment = .center
        resultadoLabel.numberOfLines = 0
        resultadoLabel.font = .preferredFont(forTextStyle: .title3)

        calcularButton.setTitle("Calcular monto final", for: .normal)
        calcularButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        calcularButton.addTarget(self, action: #selector(calcular), for: .touchUpInside)

        volverButton.setTitle("← Volver al menú", for: .normal)
        volverButton.addTarget(self, action: #selector(volverAlMenu), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titulo, capitalField, tasaField, anosField, calcularButton, resultadoLabel, volverButton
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
            let capital = Double(capitalField.text ?? ""),
            let tasa = Double(tasaField.text ?? ""),
            let anos = Double(anosField.text ?? ""),
            capital > 0, tasa >= 0, anos > 0
        else {
            resultadoLabel.text = "Completa los datos con valores válidos"
            return
        }

        let montoFinal = capital * pow(1 + tasa / 100, anos)
        resultadoLabel.text = String(format: "Monto final: S/ %.2f", montoFinal)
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
