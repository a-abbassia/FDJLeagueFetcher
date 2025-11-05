//
//  ViewDidLoadModifier.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import SwiftUI

extension View {
    public func onViewDidLoad(perform action: @escaping () -> Void) -> some View {
        self.modifier(ViewDidLoadModifier(action: action))
    }
}

struct ViewDidLoadModifier: ViewModifier {
    @State private var viewDidLoad = false
    let action: (() -> Void)?
    
    func body(content: Content) -> some View {
        content.onAppear {
            if !self.viewDidLoad {
                self.viewDidLoad = true
                    action?()
            }
        }
    }
}
