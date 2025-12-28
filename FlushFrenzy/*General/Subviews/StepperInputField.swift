//
//  StepperInputField.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct StepperInputField: View {
    @Binding var value: Int
    var range: ClosedRange<Int> = 0...(.max)
    
    
    @FocusState private var inputFieldFocused: Bool
    
    var body: some View {
        HStack {
            
            // DOWN  BUTTON
            Button("Decrease", systemImage: "arrow.uturn.down") {
                guard value >= range.lowerBound else { return }
                value -= 1
            }
            
            // NUMBER TEXT FIELD
            TextField("Age", value: $value, formatter: NumberFormatter())
                .font(.emphasizedTitle)
                .tint(.white)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.Pink._600)
                .minimumScaleFactor(0.4)
                .keyboardType(.numberPad)
                .focused($inputFieldFocused)
                .toolbar {
                    ToolbarItem(placement: .keyboard) {
                        Button("Done") {
                            inputFieldFocused = false
                        }
                    }
                }
                .onChange(of: value) { oldValue, newValue in
                    if newValue > range.upperBound || newValue < range.lowerBound {
                        value = oldValue
                    }
                }
            
            // UP  BUTTON
            Button("Decrease", systemImage: "arrow.uturn.up") {
                guard value <= range.upperBound else { return }
                value += 1
            }
            
        }
        .buttonStyle(RoundIconButtonStyle(style: .stroked))
        .buttonRepeatBehavior(.enabled)
        
        .padding(.vertical, 8)
        .padding(.horizontal, 20)
        .background(Color.Pink._50, in: .rect(cornerRadius: 25))
        .linearShadow(finalOffset: 4, color: .Pink._400)
    }
}

#Preview {
    @Previewable @State var age = 5
    StepperInputField(value: $age, range: 4...100)
        .frame(width: 250)
}
