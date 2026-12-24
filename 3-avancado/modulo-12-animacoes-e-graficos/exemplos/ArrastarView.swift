// exemplo: Gesto de arrastar
import SwiftUI

struct ArrastarView: View {
    @State private var deslocamento = CGSize.zero

    var body: some View {
        VStack(spacing: 40) {
            Text("Arraste o cartão").font(.title2)

            RoundedRectangle(cornerRadius: 24)
                .fill(.purple.gradient)
                .frame(width: 200, height: 280)
                .overlay {
                    Image(systemName: "hand.draw.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(.white)
                }
                .offset(deslocamento)
                .rotationEffect(.degrees(deslocamento.width / 15))
                .gesture(
                    DragGesture()
                        .onChanged { deslocamento = $0.translation }
                        .onEnded { _ in
                            withAnimation(.spring) { deslocamento = .zero }
                        }
                )
        }
    }
}

#Preview {
    ArrastarView()
}
