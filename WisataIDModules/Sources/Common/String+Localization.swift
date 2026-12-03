//
//  String+Localization.swift
//  WisataIDModules
//
//  Created by ais on 02/12/26.
//

import Foundation

public extension String {
    var localized: String {
        String(localized: String.LocalizationValue(self), bundle: .module)
    }

    func localized(with arguments: CVarArg...) -> String {
        let format = NSLocalizedString(self, bundle: .module, comment: "")
        return String(format: format, arguments: arguments)
    }
}
