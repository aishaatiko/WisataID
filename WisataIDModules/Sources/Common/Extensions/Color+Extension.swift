//
//  Color+Extension.swift
//  WisataIDModules
//
//  Created by ais on 02/12/26.
//

import SwiftUI

public extension Color {
    static let darkGreen = Color("DarkGreen", bundle: .module)
    static let lightGreen = Color("LightGreen", bundle: .module)
    static let mediumGreen = Color("MediumGreen", bundle: .module)
    static let backgroundColor = Color("backgroundColor", bundle: .module)
}

public extension ShapeStyle where Self == Color {
    static var darkGreen: Color { .darkGreen }
    static var lightGreen: Color { .lightGreen }
    static var mediumGreen: Color { .mediumGreen }
    static var backgroundColor: Color { .backgroundColor }
}
