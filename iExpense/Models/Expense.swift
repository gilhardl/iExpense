//
//  Expense.swift
//  iExpense
//
//  Created by Lucas GILHARD on 03/09/2025.
//

import Foundation
import SwiftUICore

struct Expense: Identifiable, Codable {
    var id = UUID()
    let name: String
    let kind: Kind
    let amount: Double
    
    enum Kind: String, CaseIterable, Codable {
        case personal = "Personal"
        case professional = "Professional"
    }

}

class ExpensesModelData: ObservableObject {
    @Published var expenses = [Expense]() {
        didSet {
            if let encodedExpenses = try? JSONEncoder().encode(expenses) {
                UserDefaults.standard.set(encodedExpenses, forKey: UserDefaultsKeys.expenses.rawValue)
            }
        }
    }
    
    init() {
        if let savedExpenses = UserDefaults.standard.data(forKey: UserDefaultsKeys.expenses.rawValue) {
            if let decodedExpenses = try? JSONDecoder().decode([Expense].self, from: savedExpenses) {
                expenses = decodedExpenses
                return
            }
        }
        
        expenses = []
    }
}
