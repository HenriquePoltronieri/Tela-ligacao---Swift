//
//  ContentView.swift
//  IOS_3A1_HenriquePoltronieri_mascara
//
//  Created by COTEMIG on 21/05/26.
//

import SwiftUI

struct RowMenuView: View {
    let imageName: String
    let buttonTags: [String]
    let backgroundColor: Color
    var textColor: Color = .black 

    var body: some View {
        HStack {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(Circle())
            
            ForEach(buttonTags, id: \.self) { tag in
                Text(tag)
                    .font(.subheadline.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(backgroundColor)
                    .foregroundStyle(textColor)
                    .clipShape(Capsule())
            }
        }
        .padding(10)
    }
}

struct ContentView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            RowMenuView(
                imageName: "Spotify_icon.svg",
                buttonTags: ["Musicas", "Playlists", "Favoritos"],
                backgroundColor: .green
            )
            
            RowMenuView(
                imageName: "escudo_galo",
                buttonTags: ["Jogadores", "Estádio", "Jogos"],
                backgroundColor: .black,
                textColor: .white
            )
            
            RowMenuView(
                imageName: "claude_logo",
                buttonTags: ["Chat", "Historico", "Assinaturas"],
                backgroundColor: .orange.opacity(0.7)
            )
        }
    }
}

#Preview {
    ContentView()
}
