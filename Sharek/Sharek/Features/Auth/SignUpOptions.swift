//
//  SignUpOptions.swift
//  Sharek
//
//  Created by Mohammed Alshammari on 21/12/2026.
//

import SwiftUI

struct SignUpOptions: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Spacer()

                // TODO: HIGH - Set Sharek logo
                Image(systemName: "xmark")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .padding(.bottom, 80)

                welcomeTitle

                Spacer()

                // TODO: LOW - We need to add other options of Sign in
                // Such as Sign in with Apple or Google account
                NavigationLink(destination: {
                    SignUpWithEmailScreen()
                }, label: {
                    Text(.signUpWithEmail)
                        .PrimaryButtonStyle()
                })
                .padding(.bottom, 8)

                // TODO: MED - Set a differenet colors in terms and privcy policy when we have them
                Text(.signInTermsNotice)
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.textSecondary)
                    .padding(.bottom, 16)
            }
            .padding(.horizontal, 16)
            .background(.backgroundPrimary)
        }
    }

    var welcomeTitle: some View {
        VStack(spacing: 4) {
            Text(.signInWelcomeTitle)
                .font(.title)
                .bold()
                .foregroundStyle(.textPrimary)

            Text(.signInWelcomeBody)
                .font(.callout)
                .foregroundStyle(.textSecondary)
                .padding(.horizontal, 16) // + the VStack's 16 = 32
        }
        .multilineTextAlignment(.center)
    }
}

#Preview {
    SignUpOptions()
}
