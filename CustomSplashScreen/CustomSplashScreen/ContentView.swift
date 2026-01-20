//
//  ContentView.swift
//  CustomSplashScreen
//
//  Created by Sean Veal on 1/19/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplashScreen: Bool = true
    var body: some View {
        ZStack {
            if showSplashScreen {
                SplashScreen()
                    .transition(CustomSplashTransition1(isRoot: false))
            } else {
                RootView()
                    .transition(CustomSplashTransition1(isRoot: true))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.black)
        .ignoresSafeArea()
        .task {
            guard showSplashScreen else { return }
            try? await Task.sleep(for: .seconds(0.5))
            withAnimation(.smooth(duration: 0.55), completionCriteria: .logicallyComplete) {
                showSplashScreen = false
            } completion: {
                
            }
        }
    }
    
    var safeArea: UIEdgeInsets {
        if let safeArea = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.keyWindow?.safeAreaInsets {
            return safeArea
        }
        
        return .zero
    }
}

struct CustomSplashTransition: Transition {
    var isRoot: Bool
    func body(content: Content, phase: TransitionPhase) -> some View {
        content
            .offset(y: phase.isIdentity ? 0 : isRoot ? screenSize.height : -screenSize.height)
    }
    
    /// Current Screen Size (Without the usage of Geometry Reader)
    var screenSize: CGSize {
        if let screenSize = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.screen.bounds.size {
            return screenSize
        }
        
        return .zero
    }
}

struct CustomSplashTransition1: Transition {
    var isRoot: Bool
    func body(content: Content, phase: TransitionPhase) -> some View {
        content
            .rotation3DEffect(
                .init(degrees: phase.isIdentity ? 0 : isRoot ? 70 : -70),
                axis: (x: 0, y: 1, z: 0),
                anchor: isRoot ? .leading : .trailing
            )
            .offset(x: phase.isIdentity ? 0 : isRoot ? screenSize.width : -screenSize.width)
    }
    
    /// Current Screen Size (Without the usage of Geometry Reader)
    var screenSize: CGSize {
        if let screenSize = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.screen.bounds.size {
            return screenSize
        }
        
        return .zero
    }
}

struct SplashScreen: View {
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.splashBackground)
            
            Image(.splashIcon)
        }
        .ignoresSafeArea()
    }
}

struct RootView: View {
    var body: some View {
        TabView {
            Tab.init("Home", systemImage: "house") {
                Text("Home")
            }
            
            Tab.init("Search", systemImage: "magnifyingglass") {
                Text("Search")
            }
            
            Tab.init("Settings", systemImage: "gearshape") {
                Text("Settings")
            }
        }
    }
}

#Preview {
    ContentView()
}
