// exemplo: VStack, HStack e ZStack
import SwiftUI

struct Bloco: View {
    let numero: Int
    let cor: Color

    var body: some View {
        Text("\(numero)")
            .font(.title).bold()
            .foregroundStyle(.white)
            .frame(width: 64, height: 64)
            .background(cor, in: .rect(cornerRadius: 12))
    }
}

struct PilhasView: View {
    var body: some View {
        VStack(spacing: 24) {
            Text("HStack: lado a lado")
            HStack(spacing: 12) {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green)
                Bloco(numero: 3, cor: .blue)
            }

            Text("VStack: um embaixo do outro")
            VStack(spacing: 12) {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green)
                Bloco(numero: 3, cor: .blue)
            }

            Text("ZStack: um sobre o outro")
            ZStack {
                Bloco(numero: 1, cor: .red)
                Bloco(numero: 2, cor: .green).offset(x: 24, y: 24)
                Bloco(numero: 3, cor: .blue).offset(x: 48, y: 48)
            }
        }
        .font(.headline)
    }
}

#Preview {
    PilhasView()
}
