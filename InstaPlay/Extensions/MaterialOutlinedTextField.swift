//
//  MaterialOutlinedTextField.swift
//  InstaPlay
//
//  Created by Adham Raouf on 01/12/2025.
//

import SwiftUI

struct MaterialOutlinedTextField: View {
    @Binding var text: String
    var geo: GeometryProxy
    var label: String
    var placeholder: String = ""
    var leadingIcon: Image? = nil
    var trailingIcon: Image? = nil
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var autocapitalization: TextInputAutocapitalization? = .never
    var disableAutocorrection: Bool = true
    var maxLength: Int? = nil
    var errorText: String? = nil
    var onCommit: (() -> Void)? = nil
    var onEditingChanged: ((Bool) -> Void)? = nil
    
    var isDisabled: Bool = false

    
    // ⭐ NEW OPTIONAL CUSTOM BUTTON
    var customButton: (() -> AnyView)? = nil
    var customButtonAction: (() -> Void)? = nil
    
    
    // Styling
    var cornerRadius: CGFloat = 8
    var borderWidth: CGFloat = 1.0
    var labelScale: CGFloat = 0.85
    var focusedColor: Color = Color.gray
    var unfocusedColor: Color = Color.gray
    var errorColor: Color = .red
    
    // Internal state
    @FocusState private var isFocused: Bool
    @State private var isSecureTextVisible: Bool = false
    
    private var hasText: Bool { !text.isEmpty }
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .leading) {
                // Border
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(borderColor, lineWidth: borderWidth)
                    .background(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .fill(Color.white) // adjust background as needed
                    )
                    .animation(.easeInOut(duration: 0.18), value: borderColor)
                    .frame(width: geo.size.width / 1.09, height: geo.size.height / 14)
                    
                HStack(spacing: 8) {
                    // Leading icon (optional)
                    if let leading = leadingIcon {
                        leading
                            .resizable()
                            .scaledToFit()
                            .frame(width: 17, height: 17)
                            .padding(.leading, 12)
                    }
                    
                    // Field + placeholder handling
                    ZStack(alignment: .leading) {
                        // Floating label
                        Text(label)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(labelColor)
                            .background(Color.white)
                            .scaleEffect((isFocused || hasText) ? labelScale : 1.0, anchor: .leading)
                            .offset(x:(isFocused || hasText) ? -5 : 0, y: (isFocused || hasText) ? -28 : 0)
                            .padding(.leading, labelPadding)
                            .animation(.spring(response: 0.28, dampingFraction: 0.7), value: isFocused)
                            .onTapGesture {
                                                           if !isDisabled { self.isFocused = true }
                                                       }
                        // Real text field
                        HStack {
                            if isSecure && !isSecureTextVisible {
                                SecureField(placeholder, text: $text, onCommit: {
                                    onCommit?()
                                })
                                .textInputAutocapitalization(autocapitalization)
                                .disableAutocorrection(disableAutocorrection)
                                .keyboardType(keyboardType)
                                .focused($isFocused)
                                .tint(Color.black)
                                .onChange(of: text) { oldValue, newValue in
                                    enforceMaxLength(newValue)
                                }
                                .onSubmit {
                                    onCommit?()
                                }
                                .disabled(isDisabled)

                            } else {
                                TextField(placeholder, text: $text, onEditingChanged: { editing in
                                    onEditingChanged?(editing)
                                }, onCommit: {
                                    onCommit?()
                                })
                                .textInputAutocapitalization(autocapitalization)
                                .disableAutocorrection(disableAutocorrection)
                                .keyboardType(keyboardType)
                                .focused($isFocused)
                                .tint(Color.gray)

                                .onChange(of: text) { oldValue, newValue in
                                    enforceMaxLength(newValue)
                                }
                                .onSubmit {
                                    onCommit?()
                                }
                                .disabled(isDisabled)

                            }
                            
                            // Trailing icons: secure visibility toggle OR custom trailing icon
                            if isSecure {
                                Button { isSecureTextVisible.toggle() } label: {
                                    Image(systemName: isSecureTextVisible ? "eye.slash" : "eye")
                                        .imageScale(.medium)
                                }
                                .padding(.trailing, 10)
                                .disabled(isDisabled)

                            }
                            
                            // ⭐ CUSTOM BUTTON (If provided)
                            if let customButton = customButton {
                                Button {
                                    customButtonAction?()
                                } label: {
                                    customButton()
                                }
                                .padding(.trailing, 6)
                                .disabled(isDisabled)

                            }
                            
                            // Default trailing icon
                            if let trailing = trailingIcon {
                                trailing
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 20, height: 20)
                                    .padding(.trailing, 10)
                                    .disabled(isDisabled)

                            }
                        }
                        .padding(.vertical, 12)
                        .padding(.leading, innerFieldLeadingPadding)
                        .padding(.trailing, 6)
                        .opacity(isDisabled ? 0.7 : 1.0) // visually indicate disabled state

                    }
                    
                }
            }
            .frame(minHeight: 56)
            // Error text
            if let error = errorText, !error.isEmpty {
                Text(error)
                    .font(.system(size: 12))
                    .foregroundColor(errorColor)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.leading, 6)
            }
        }
        .onChange(of: isFocused) { oldValue, newValue in
            // slight callback for parent's awareness
            onEditingChanged?(newValue)
        }
        .padding(.horizontal, 0)
    }
    
    // MARK: - Helpers & computed properties
    
    private var borderColor: Color {
        if let error = errorText, !error.isEmpty { return errorColor }
        return isFocused ? focusedColor : unfocusedColor
    }
    
    private var labelColor: Color {
        if let error = errorText, !error.isEmpty { return errorColor }
        return isFocused ? focusedColor : Color.gray
    }
    
    // Background behind label to "cut" the border where the floating label sits.
    // We use a small white rectangle (match view background) to mask the stroke behind the label.
    private var labelBackground: some View {
        // Note: If your container background isn't white, change Color.white.
        Color.white
            .frame(width: 8, height: 20)
            .offset(x: -6, y: 0)
    }
    
    // Padding adjustments when label floats vs normal state
    private var labelPadding: CGFloat {
        // add extra left padding if leading icon exists
        (leadingIcon == nil) ? 20 : 5
    }
    
    private var innerFieldLeadingPadding: CGFloat {
        // align text with label when there's a leading icon or not
        (leadingIcon == nil) ? 12 : 4
    }
    
    private func enforceMaxLength(_ newValue: String) {
        guard let max = maxLength, newValue.count > max else { return }
        text = String(newValue.prefix(max))
    }
}







extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 120, 74)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
