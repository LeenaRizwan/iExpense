//
//  ContentView.swift
//  iExpense
//
//  Created on 02/07/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var showingAddExpense = false
    @State private var expenseType = "All"
    @State private var sortOrder = [
        SortDescriptor(\ExpenseItem.name),
        SortDescriptor(\ExpenseItem.amount)
    ]

    var body: some View {
        NavigationStack {
            ExpensesList(type: expenseType, sortOrder: sortOrder)
                .navigationTitle("iExpense")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Add Expense", systemImage: "plus") {
                            showingAddExpense = true
                        }
                    }

                    ToolbarItem(placement: .topBarTrailing) {
                        Menu("Sort", systemImage: "arrow.up.arrow.down") {
                            Picker("Sort", selection: $sortOrder) {
                                Text("Name")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.name),
                                        SortDescriptor(\ExpenseItem.amount)
                                    ])

                                Text("Amount")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.amount),
                                        SortDescriptor(\ExpenseItem.name)
                                    ])
                            }
                        }
                    }

                    ToolbarItem(placement: .topBarLeading) {
                        Menu("Filter", systemImage: "line.3.horizontal.decrease.circle") {
                            Picker("Filter", selection: $expenseType) {
                                Text("All Expenses").tag("All")
                                Text("Personal").tag("Personal")
                                Text("Business").tag("Business")
                            }
                        }
                    }
                }
                .sheet(isPresented: $showingAddExpense) {
                    AddView()
                }
        }
    }
}

struct ExpensesList: View {
    @Environment(\.modelContext) var modelContext
    @Query var expenses: [ExpenseItem]

    init(type: String = "All", sortOrder: [SortDescriptor<ExpenseItem>]) {
        if type == "All" {
            _expenses = Query(sort: sortOrder)
        } else {
            let filterType = type
            _expenses = Query(
                filter: #Predicate { $0.type == filterType },
                sort: sortOrder
            )
        }
    }

    var body: some View {
        List {
            ForEach(expenses) { item in
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)

                        Text(item.type)
                    }

                    Spacer()

                    Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .foregroundStyle(amountColor(for: item.amount))
                }
            }
            .onDelete(perform: removeItems)
        }
    }

    func removeItems(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(expenses[index])
        }
    }

    private func amountColor(for amount: Double) -> Color {
        if amount < 100 {
            .green
        } else if amount < 1000 {
            .orange
        } else {
            .red
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: ExpenseItem.self, inMemory: true)
}
