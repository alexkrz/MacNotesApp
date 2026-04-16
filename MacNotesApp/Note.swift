//
//  Note.swift
//  MacNotesApp
//
//  Created by Alexander Kurz on 16.04.26.
//

import SwiftUI
import Foundation

struct Note: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var boday: String
}
