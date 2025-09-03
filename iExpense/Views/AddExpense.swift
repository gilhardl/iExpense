//
//  AddExpense.swift
//  iExpense
//
//  Created by Lucas GILHARD on 03/09/2025.
//

import SwiftUI

struct AddExpense: View {
    @ObservedObject var modelData: ExpensesModelData
    
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var kind = Expense.Kind.personal
    @State private var amount = 0.0

    var body: some View {
        NavigationView {
            Form {
                TextField("Expense", text: $name)

                Picker("Purpose", selection: $kind) {
                    ForEach(Expense.Kind.allCases, id: \.self) {
                        Text($0.rawValue)
                    }
                }

                TextField(
                    "Amount",
                    value: $amount,
                    format: .currency(code: Locale.current.currency?.identifier ?? "USD")
                )
                .keyboardType(.decimalPad)
            }
            .navigationTitle("Add expense")
            .toolbar {
                Button("Done") {
                    modelData.expenses.append(
                        Expense(
                            name: name,
                            kind: kind,
                            amount: amount
                        )
                    )
                    
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddExpense(modelData: ExpensesModelData())
}
