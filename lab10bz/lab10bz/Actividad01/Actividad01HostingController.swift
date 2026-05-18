//
//  Actividad01HostingController.swift
//  lab10bz
//

import SwiftUI
import UIKit

final class Actividad01HostingController: UIHostingController<Actividad01View> {

    init() {
        super.init(rootView: Actividad01View())
        title = "Actividad 01"
    }

    @MainActor required dynamic init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
