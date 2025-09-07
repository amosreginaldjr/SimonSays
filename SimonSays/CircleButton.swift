//
//  CircleButton.swift
//  SimonSays
//
//  Created by Amos Reginald Jr. on 9/7/25.
//

import SwiftUI

public struct CircleButton: View
{
    @State var buttonColor: Color/* = .blue*/
    var buttonSize: CGFloat = 100
    var buttonID = UUID()
    var onTap: (UUID) -> Void
    
    
    public var body: some View
    {
        Button {
             onTap(buttonID)
        } label: {
            Circle()
                .fill(buttonColor)
                .frame(width: buttonSize, height: buttonSize)
                .shadow(radius: 5)
        }
    }
}

#Preview {
    CircleButton(
            buttonColor: .blue,
            buttonSize: 100,
            buttonID: UUID()
        ) { id in
            print("Preview tap: \(id)")
        }
}
