import Foundation

struct Monkey: Identifiable, Hashable, Codable {
    let id = UUID()
    let name: String
    let species: String
    let age: Int
    let description: String?
}

extension Monkey {
    static let sampleData: [Monkey] = [
        Monkey(name: "George", species: "Capuchin", age: 4, description: "Curious and playful."),
        Monkey(name: "Kiki", species: "Spider Monkey", age: 7, description: "Loves swinging."),
        Monkey(name: "Momo", species: "Howler Monkey", age: 5, description: "Vocal and social."),
        Monkey(name: "Luna", species: "Squirrel Monkey", age: 3, description: "Quick and energetic."),
    ]
}
