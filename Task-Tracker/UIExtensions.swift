//
//  UIExtensions.swift
//  Task-Tracker
//
//  Created by Pascal Fischer on 22.04.26.
//

import SwiftUI

extension Label where Title == Text, Icon == Image {
    /// Convenience init to create a label from a date with a calendar icon
    init(_ date: Date, style: Text.DateStyle) {
        self = Label {
            Text(date, style: style)
        } icon: {
            Image(systemName: "calendar")
        }
    }
}
