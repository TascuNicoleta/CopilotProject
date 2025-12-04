import SwiftUI

struct MonkeyDetailView: View {
    let monkey: Monkey

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "leaf.arrow.circlepath")
                .resizable()
                .frame(width: 100, height: 100)
                .foregroundStyle(.green)
            Text(monkey.name)
                .font(.largeTitle)
                .bold()
            Text("Species: \(monkey.species)")
                .font(.headline)
            Text("Age: \(monkey.age)")
                .font(.subheadline)
            if let desc = monkey.description {
                Text(desc)
                    .padding(.top)
            }
            Spacer()
        }
        .padding()
        .navigationTitle(monkey.name)
    }
}

#Preview {
    NavigationStack {
        MonkeyDetailView(monkey: Monkey.sampleData[0])
    }
}
