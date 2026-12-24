// exemplo: Solução: tela de clima
import SwiftUI

struct PrevisaoDia: View {
    let dia: String
    let icone: String
    let graus: Int

    var body: some View {
        VStack(spacing: 10) {
            Text(dia).font(.caption).bold()
            Image(systemName: icone)
                .symbolRenderingMode(.multicolor)
                .font(.title)
            Text("\(graus)°").font(.title3).bold()
        }
        .frame(maxWidth: .infinity)
    }
}

struct ClimaView: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .cyan], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 12) {
                Text("Recife").font(.largeTitle)
                Image(systemName: "cloud.sun.fill")
                    .symbolRenderingMode(.multicolor)
                    .font(.system(size: 120))
                Text("29°").font(.system(size: 80, weight: .medium))
                Spacer()
                HStack {
                    PrevisaoDia(dia: "SEG", icone: "sun.max.fill", graus: 31)
                    PrevisaoDia(dia: "TER", icone: "cloud.rain.fill", graus: 27)
                    PrevisaoDia(dia: "QUA", icone: "cloud.sun.fill", graus: 28)
                    PrevisaoDia(dia: "QUI", icone: "wind", graus: 26)
                }
                .padding()
                .background(.white.opacity(0.2), in: .rect(cornerRadius: 20))
            }
            .foregroundStyle(.white)
            .padding()
        }
    }
}

#Preview {
    ClimaView()
}
