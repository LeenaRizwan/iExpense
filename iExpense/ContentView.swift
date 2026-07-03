//
//  ContentView.swift
//  iExpense
//
//  Created on 02/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var expenses = Expenses()
    @State private var showingAddExpenses = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Personal Expenses")) {
                    List {
                        ForEach(expenses.items, id: \.id) { item in
                            if (item.type == "Personal"){
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(item.name)
                                            .font(.headline)
                                    }
                                    
                                    Spacer()
                                    Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                                        .foregroundColor(item.amount < 100 ? .green : (item.amount < 1000 ? .orange : .red))
                                }
                            }
                        }
                        .onDelete(perform: removeItems)
                    }
                }
                Section(header: Text("Business Expenses")) {
                    List {
                        ForEach(expenses.items, id: \.id) { item in
                            if (item.type == "Business"){
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(item.name)
                                            .font(.headline)
                                    }
                                    
                                    Spacer()
                                    Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                                        .foregroundColor(item.amount < 100 ? .green : (item.amount < 1000 ? .orange : .red))
                                }
                            }
                        }
                        .onDelete(perform: removeItems)
                    }
                }
            }
            .navigationTitle("iExpense")
            .toolbar {
                Button("Add Expense", systemImage: "plus") {
                    showingAddExpenses = true
                }
            }
            .sheet(isPresented: $showingAddExpenses) {
                AddView(expenses: expenses)
            }
        }
    }
    
    func removeItems(at offsets: IndexSet) {
        expenses.items.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
