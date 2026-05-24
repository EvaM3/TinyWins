//
//  TinyWinsApp.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz 
//

import SwiftUI
import SwiftData

@main
struct TinyWinsApp: App {
    var body: some Scene {
        WindowGroup {
            TinyWinsRootView()
                .modelContainer(for: TinyWin.self)
        }
    }
}





//@main
//struct TinyWinsApp: App {
//    var body: some Scene {
//        WindowGroup {
//            MainTabView()
//        }
//        .modelContainer(for: TinyWin.self)
//    }
//}
