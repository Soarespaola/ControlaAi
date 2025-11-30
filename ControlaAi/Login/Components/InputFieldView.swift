//
//  Untitled.swift
//  ControlaAi
//
//  Created by Paola Alcantara Soares on 30/11/25.
//

import SwiftUI

struct InputFieldView: View {
    var label: String
    var placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var icon: String? = nil

    // Controle do olho (usado só em campos de senha)
    @Binding var showPassword: Bool
    
    // Controle externo de foco
    var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            // LABEL
            Text(label)
                .font(.system(size: 18, weight: .regular))
                .foregroundColor(.black.opacity(0.8))

            HStack(spacing: 12) {

                // Ícone à esquerda
                if let icon = icon {
                    Image(systemName: icon)
                        .foregroundColor(.gray)
                }

                // Campo normal ou seguro com olho
                if isSecure {
                    if showPassword {
                        TextField(placeholder, text: $text)
                            .textContentType(.password)
                    } else {
                        SecureField(placeholder, text: $text)
                            .textContentType(.password)
                    }
                } else {
                    TextField(placeholder, text: $text)
                }

                // Olho aparece apenas se for campo seguro
                if isSecure {
                    Button(action: {
                        showPassword.toggle()
                    }) {
                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isFocused ? Color.yellow : Color(.systemGray4), lineWidth: 2)
            )
        }
    }
}

