//
//  Expenses.swift
//  iExpense
//
//  Created on 03/07/2026.
//

import Foundation
import SwiftUI

@Observable
class Expenses {
    var items = [ExpenseItem]() {
        
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
        init () {
            if let savedItems = UserDefaults.standard.data(forKey: "Items") {
                if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
                self.items = decodedItems
                return
            }
        }
            items = []
        }
}
