//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by Malachi on 1/30/26.
//

import SwiftUI

struct ContentView: View {
    // Step2: Create Variables
    @State private var billAmount: Double = 50.0
    @State private var tipPercentage: Double = 15.0
    @State private var numberOfPeople: Double = 1.0
    @State private var showResults: Bool = false
    
    // Step 2: Add Computed Properties
    var tipAmount: Double {
        billAmount * (tipPercentage / 100)
    }
    
    var totalAmount: Double {
        billAmount + tipAmount
    }
    
    var amountPerPerson: Double {
        // Step 2 logic for splittintg total
        numberOfPeople > 0 ? totalAmount / numberOfPeople : totalAmount
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                VStack(spacing: 8) {
                    Text("Modern Tip Calculator")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Text("Tip Calculator")
                        .font(.system(size: 34, weight: .bold))
                }
                .padding(.top, 20)
                
                //Money icon symbol
                Image(systemName: "dollarsign.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.black)
                
                // Step 3: Create input sliders
                VStack(spacing: 30) {
                    
                    VStack {
                        Text("Bill Amount")
                            .fontWeight(.medium)
                        // Step 3: Display as currency
                        Text("\(billAmount, format: .currency(code: "USD"))")
                            .font(.title2).bold().foregroundColor(.purple)
                        Slider(value: $billAmount, in: 0...500)
                            .accentColor(.purple)
                    }
                    
                    VStack {
                        Text("Tip Percentage")
                            .fontWeight(.medium)
                        Text("\(Int(tipPercentage))%")
                            .font(.title2).bold().foregroundColor(.green)
                        Slider(value: $tipPercentage, in: 0...30)
                            .accentColor(.green)
                    }
                    VStack {
                        Text("Number of People")
                            .fontWeight(.medium)
                        Text("\(Int(numberOfPeople))")
                            .font(.title2).bold().foregroundColor(.orange)
                        Slider(value: $numberOfPeople, in: 1...20)
                            .accentColor(.orange)
                    }
                }
                .padding(.horizontal)
                
                // Step 3: Display Calculated Results
                if showResults {
                    VStack(spacing: 12) {
                        ResultRow(label: "Tip amount", value: tipAmount)
                        ResultRow(label: "Total amount", value: totalAmount)
                        ResultRow(label: "Amount per person", value: amountPerPerson)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(15)
                    .shadow(radius: 5)
                    .padding(.horizontal)
                }
                Spacer() // Step 4: Add spacing for alignment
                
                // Step 3: Add a Button to toggle visibility
                Button(action: {
                    withAnimation {
                        showResults.toggle()
                    }
                }) {
                    Text(showResults ? "Hide Results" : "Calculate")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                    
                        .background(showResults ? Color.red : Color.blue)
                        .cornerRadius(12)
                        .shadow(radius: 3)
                }
                .padding(.horizontal)
                .padding(.bottom)
                
            }
            .padding() //Step: 4 Applying padding for better alignment
        }
    }
    
    
    struct ResultRow: View {
        let label: String
        let value: Double
        
        var body: some View {
            HStack {
                Text(label)
                    .foregroundColor(.secondary)
                Spacer()
                Text("\(value, format: .currency(code: "USD"))")
                    .bold()
            }
        }
    }
    
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            ContentView()
        }
    }
}
