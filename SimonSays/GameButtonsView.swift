//
//  GameButtonsView.swift
//  SimonSays
//
//  Created by Amos Reginald Jr. on 9/7/25.
//

import SwiftUI

public struct GameButtonsView: View
{
    public var body: some View
    {
        VStack
        {
            Circle()
                .fill(Color.blue)
                .frame(width: 100, height: 100)
            
            Circle()
                .fill(Color.red)
                .frame(width: 100, height: 100)
        }
    }
}

#Preview {
    GameButtonsView()
}
