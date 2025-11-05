//
//  ErrorView.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import SwiftUI

struct ErrorView: View {
    let message: String
    let retry: () -> Void
    
    var body: some View {
        VStack(spacing: Spacing._16) {
            Image(systemName: Icons.Leagues.exclamationTriangle)
                .font(.system(size: FrameSize._60))
                .foregroundColor(Color.fdj_orange)
            
            Text(Strings.Error.title)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(message)
                .font(.body)
                .foregroundColor(Color.fdj_darkGray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button(action: retry) {
                Text(Strings.Error.retry)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, Padding._32)
                    .padding(.vertical, Padding._12)
                    .background(Color.fdj_blueLight)
                    .cornerRadius(Radius._12)
            }
        }
        .padding()
    }
}

#Preview {
    ErrorView(message: "No data", retry: {})
}
