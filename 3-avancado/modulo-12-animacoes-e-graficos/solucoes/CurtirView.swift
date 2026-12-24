// exemplo: Solução: botão de curtir
import SwiftUI

struct CurtirView: View {
    @State private var curtiu = false

    var body: some View {
        Button {
            withAnimation(.bouncy) { curtiu.toggle() }
        } label: {
            Image(systemName: curtiu ? "heart.fill" : "heart")
                .font(.system(size: 120))
                .foregroundStyle(curtiu ? .red : .gray)
                .scaleEffect(curtiu ? 1.2 : 1)
        }
        .sensoryFeedback(.success, trigger: curtiu) // vibra no aparelho real
        .accessibilityLabel(curtiu ? "Descurtir" : "Curtir")
    }
}

#Preview {
    CurtirView()
}
