//
//  SignUpWithEmailScreen.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 21/12/2026.
//

import SwiftUI

struct SignUpWithEmailScreen: View {
    @State private var email: String = ""
    @FocusState private var isFouced: Bool

    var body: some View {
        ZStack {
            VStack {
                Spacer()
                    .frame(height: 20)

                VStack(spacing: 32) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Spacer()
                        }
                        Text(.emailTitle)
                            .font(.title)
                            .bold()
                            .foregroundStyle(.textPrimary)

                        Text(.emailBody)
                            .font(.callout)
                            .foregroundStyle(.textSecondary)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text(.emailFieldLabel)
                            .font(.subheadline)
                            .foregroundStyle(.textSecondary)

                        emailField

                        Text(.emailFieldHelper)
                            .font(.footnote)
                            .foregroundStyle(.textSecondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 16)

                Spacer()

                Spacer()

                NavigationLink {
                    OTPScreen()
                } label: {
                    Text(.sendCode)
                        .PrimaryButtonStyle()
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
            .background(.backgroundPrimary)
            .onAppear { isFouced = true }
            .onTapGesture { isFouced = false }
        }
        .ignoresSafeArea(.keyboard)
    }

    var emailField: some View {
        TextField(.emailFieldLabel, text: $email)
            .padding(.horizontal, 8)
            .focused($isFouced)
            .frame(maxWidth: .infinity, maxHeight: 48)
            .background(.backgroundCard)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isFouced ? .brandPrimary : .gray, lineWidth: 1.5)
            }
            .font(.body)
    }
}

#Preview {
    SignUpWithEmailScreen()
}
