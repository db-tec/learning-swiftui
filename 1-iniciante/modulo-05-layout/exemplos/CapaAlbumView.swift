// exemplo: ZStack na prática
import SwiftUI

struct CapaAlbumView: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [.purple, .pink, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Image(systemName: "music.note")
                .font(.system(size: 140))
                .foregroundStyle(.white.opacity(0.3))
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack(alignment: .leading) {
                Text("Noites de Verão").font(.title).bold()
                Text("Banda Exemplo • 2026")
            }
            .foregroundStyle(.white)
            .padding()
        }
        .frame(width: 320, height: 320)
        .clipShape(.rect(cornerRadius: 24))
        .shadow(radius: 12)
    }
}

#Preview {
    CapaAlbumView()
}
