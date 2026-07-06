import SwiftUI


#Preview {
    TryingToUseGeometryReader()
}

struct TryingToUseGeometryReader: View {

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var isPortrait: Bool {
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }

    var body: some View {
        ZStack {
            GeometryReader { geometry in
                VStack (spacing: 0 ) {
                    Rectangle()
                        .fill(Color.red)
                        .frame(height: geometry.size.height * 0.2)
                    VStack {
                        Image("codeOfArms")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .padding(.leading, isPortrait ? 0 : 100)
                        Text("España")
                            .font(
                                .system(size: 40,
                                        weight: .heavy))
                            .foregroundColor(Color.red)
                            .padding(.bottom, 10)
                            .padding(.leading, isPortrait ? 0 : 100)

                    }
                    .frame(
                        width: geometry.size.width,
                        height: geometry.size.height * 0.6,
                        alignment: .bottomLeading)
                    .background(Color.yellow)
//                    Rectangle()
//                        .fill(Color.yellow)
//                        .frame(height: geometry.size.height * 0.6)
                    Rectangle()
                        .fill(Color.red)
                        .frame(height: geometry.size.height * 0.2)
                }

            }
        }
        .ignoresSafeArea()
    }
}
