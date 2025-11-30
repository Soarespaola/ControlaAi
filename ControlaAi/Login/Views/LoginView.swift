//
//  LoginView.swift
//  ControlaAi
//
//  Created by Paola Alcantara Soares on 30/11/25.
//


import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var celular = ""
    @State private var loginType = 0
    @State private var showPassword = false
    
    @FocusState private var focusedField: LoginField?

    let optionLogin: [(text: String, icon: String)] = [
        ("E-mail", "envelope.fill"),
        ("Celular", "iphone.gen2")
    ]

    var body: some View {
        VStack(spacing: 12) {
            
            // LOGO
            Image("logo-login")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100)
                .shadow(radius: 10)

            Text("ControlaAi")
                .font(.system(size: 40, weight: .regular))
                .padding(.top, 20)

            Text("Sua parceira em controle financeiro")
                .foregroundColor(.gray)

            Text("Entrar na sua conta")
                .font(.system(size: 20))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24)
                .padding(.top, 8)
        }
        .padding(.top, 60)

        VStack(spacing: 18) {

            // Picker
            Picker("Tipo de Login", selection: $loginType) {
                ForEach(0..<optionLogin.count, id: \.self) { index in
                    Label(optionLogin[index].text, systemImage: optionLogin[index].icon)
                        .tag(index)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 24)
            // EMAIL OU CELULAR
            if loginType == 0 {
                InputFieldView(
                    label: "E-mail",
                    placeholder: "Digite seu e-mail",
                    text: $email,
                    isSecure: false,
                    icon: "envelope.fill",
                    showPassword: .constant(false),
                    isFocused: focusedField == .email
                )
                .focused($focusedField, equals: .email)
                .padding(.horizontal, 24)
            } else {
                InputFieldView(
                    label: "Celular",
                    placeholder: "Digite seu celular",
                    text: $celular,
                    isSecure: false,
                    icon: "iphone.gen2",
                    showPassword: .constant(false),
                    isFocused: focusedField == .email
                )
                .focused($focusedField, equals: .email)
                .padding(.horizontal, 24)
            }
//            Senha
            InputFieldView(
                label: "Senha",
                placeholder: "Digite sua senha",
                text: $password,
                isSecure: true,
                icon: "lock.fill",
                showPassword: $showPassword,
                isFocused: focusedField == .password
            )
            .focused($focusedField, equals: .password)
            .padding(.horizontal, 24)

        }
        
        Button(action: {
            print("Esqueceu a senha tocado")
            // Navegar para tela de recuperação
        }) {
            Text("Esqueceu a senha?")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color.yellow)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
        .padding(.horizontal, 24)
        .padding(.top, 5)
        
        Button(action: {
            print("Entrar pressionado")
        }) {
            Text("Entrar")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    LinearGradient(
                        colors: [Color.orange, Color.yellow],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
        }
        .padding(.horizontal, 24)
        .padding(.top, 12)
        
        Button(action: {
            print("Cadastre-se")
            // Navegar para tela de recuperação
        }) {
            Text("Cadastre-se")
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(Color.yellow)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.horizontal, 24)
        .padding(.top, 5)

        Spacer()
    }
}

#Preview {
    LoginView()
}
