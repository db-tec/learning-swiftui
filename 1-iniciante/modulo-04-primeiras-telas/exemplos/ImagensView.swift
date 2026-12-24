// exemplo: Imagens e SF Symbols
import SwiftUI

struct ImagensView: View {
    var body: some View {
        VStack(spacing: 32) {
            HStack(spacing: 24) {
                Image(systemName: "heart.fill").foregroundStyle(.red)
                Image(systemName: "star.fill").foregroundStyle(.yellow)
                Image(systemName: "leaf.fill").foregroundStyle(.green)
            }
            .font(.system(size: 44))

            Image(systemName: "mountain.2.fill")
                .resizable()          // permite mudar o tamanho
                .scaledToFit()        // mantém a proporção
                .frame(width: 180)
                .padding(30)
                .foregroundStyle(.white)
                .background(.teal)
                .clipShape(.rect(cornerRadius: 24))

            Label("Localização", systemImage: "mappin.and.ellipse")
                .font(.title2)
        }
    }
}

#Preview {
    ImagensView()
}
