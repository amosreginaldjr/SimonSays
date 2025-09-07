//
//  Settings.swift
//  SimonSays
//
//  Created by Amos Reginald Jr. on 9/7/25.
//

import SwiftUI

final class Settings: ObservableObject
{
    @AppStorage(UserDefaults.hapticsEnabledKey) var hapticsEnabled = true
}
