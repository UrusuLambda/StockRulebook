//
//  StylishDatePicker.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct StylishDatePicker: View {
    @Binding var selectedDate: Date
    let label: String

    @State private var showPicker = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.gray.opacity(0.7))
                .tracking(0.5)

            Button(action: {
                showPicker.toggle()
            }) {
                HStack {
                    Image(systemName: "calendar")
                        .font(.system(size: 16))
                        .foregroundColor(.blue.opacity(0.7))

                    Text(selectedDate.formatted(date: .long, time: .omitted))
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.black)
                        .tracking(0.3)

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray.opacity(0.4))
                        .rotationEffect(.degrees(showPicker ? 180 : 0))
                }
                .padding()
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.15), lineWidth: 1.5)
                )
                .cornerRadius(10)
            }

            if showPicker {
                DatePicker("", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
                    .transition(.opacity.combined(with: .scale))
            }
        }
        .animation(.easeInOut(duration: 0.25), value: showPicker)
    }
}

struct StylishTextField: View {
    let label: String
    @Binding var text: String
    let placeholder: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.gray.opacity(0.7))
                .tracking(0.5)

            TextField(placeholder, text: $text)
                .font(.system(size: 16, weight: .regular))
                .foregroundColor(.black)
                .tracking(0.3)
                .keyboardType(keyboardType)
                .padding()
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(text.isEmpty ? Color.gray.opacity(0.15) : Color.blue.opacity(0.3), lineWidth: 1.5)
                )
                .cornerRadius(10)
        }
    }
}

struct StylishTextEditor: View {
    let label: String
    @Binding var text: String
    let placeholder: String
    var minHeight: CGFloat = 120

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.gray.opacity(0.7))
                .tracking(0.5)

            ZStack(alignment: .topLeading) {
                if text.isEmpty {
                    Text(placeholder)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.gray.opacity(0.4))
                        .tracking(0.3)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                }

                TextEditor(text: $text)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.black)
                    .tracking(0.3)
                    .lineSpacing(4)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .frame(minHeight: minHeight)
                    .scrollContentBackground(.hidden)
                    .background(Color.white)
            }
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(text.isEmpty ? Color.gray.opacity(0.15) : Color.blue.opacity(0.3), lineWidth: 1.5)
            )
            .cornerRadius(10)
        }
    }
}
