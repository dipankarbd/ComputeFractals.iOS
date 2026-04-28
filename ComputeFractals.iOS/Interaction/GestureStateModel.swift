//
//  GestureStateModel.swift
//  ComputeFractals.iOS
//
//  Created by Dipankar Biswas on 4/28/26.
//

import Foundation
import CoreGraphics
import Observation

@Observable
class GestureStateModel {
    var isInteracting: Bool = false
    var interactionScale: CGFloat = 1.0
    var interactionTranslation: CGSize = .zero
}
