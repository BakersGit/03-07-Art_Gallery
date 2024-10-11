//
//  StartView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 11.10.24.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack(alignment:.center) {
            
            Image("back1")
                .resizable()
                .blur(radius: 5)
                .opacity(0.9)
                .ignoresSafeArea()
            
            Image("back10")
                .resizable()
                .frame(width: 180, height: 280)
                .clipShape(.rect(cornerRadius: 15))
                .rotationEffect(Angle(degrees: 45))
                .blur(radius: 5)
            
            Text("The Gallery")
                .font(.system(size: 40)).italic()
                .foregroundStyle(Color.white)
                .rotationEffect(Angle(degrees: 25))
        }
        Spacer()
    }
}
#Preview {
    HomeView()
}
