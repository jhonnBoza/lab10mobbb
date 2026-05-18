//
//  Actividad02HostingController.swift
//  lab10bz
//

import SwiftUI
import UIKit

final class Actividad02HostingController: UIHostingController<Actividad02View> {

    init() {
        super.init(rootView: Actividad02View())
        title = "Actividad 02"
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
