//
//  ContentView.swift
//  iExpense
//
//  Created by Lucas GILHARD on 03/09/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var modelData = ExpensesModelData()
    
    @State private var showingAddExpenseSheet = false

    var body: some View {
        NavigationView {
            List {
                ForEach(modelData.expenses, id: \.id) { expense in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(expense.name)
                                .font(.headline)
                            Text(expense.kind.rawValue)
                        }
                        
                        Spacer()
                        
                        Text("\(expense.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    }
                }
                .onDelete(perform: removeExpenses)
            }
            .navigationTitle("iExpense")
            .toolbar {
                Button {
                    showingAddExpenseSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddExpenseSheet) {
                AddExpense(
                    modelData: modelData
                )
            }
        }
    }

    func removeExpenses(at offsets: IndexSet) {
        modelData.expenses.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
