
import SwiftUI


func calculateOffset(_ commands: [String]) -> (x: Int, y: Int)? {
    var x = 0
    var y = 0

    for command in commands {
        switch command {
        case "left":
            x -= 1
        case "right":
            x += 1
        case "up":
            y += 1
        case "down":
            y -= 1
        default:
            return nil
        }
    }

    return (x: x, y: y)
}


func drawMovementMatrix(_ commands: [String]) -> String? {
    var x = 0
    var y = 0

    var visited = Set<String>()
    func key(_ x: Int, _ y: Int) -> String {
        "\(x),\(y)"
    }

    visited.insert(key(0, 0))

    var minX = 0, maxX = 0
    var minY = 0, maxY = 0

    for command in commands {
        switch command {
        case "left": x -= 1
        case "right": x += 1
        case "up": y += 1
        case "down": y -= 1
        default:
            return nil
        }

        visited.insert(key(x, y))
        minX = min(minX, x)
        maxX = max(maxX, x)
        minY = min(minY, y)
        maxY = max(maxY, y)
    }

    var output = ""
    for row in stride(from: maxY, through: minY, by: -1) {
        for col in minX...maxX {
            output += visited.contains(key(col, row)) ? "[*] " : "[ ] "
        }
        output += "\n"
    }

    print(output)
    return output
}


struct ContentView: View {

    init() {
        // Tests
        let commands1 = ["left", "up", "left", "down", "down"]
        print(calculateOffset(commands1) as Any)
        _ = drawMovementMatrix(commands1)

        let commands2 = ["left", "right", "up", "down", "illegal"]
        print(calculateOffset(commands2) as Any)
    }

    var body: some View {
        Text("Homework 4")
            .font(.title)
            .padding()
    }
}

#Preview {
    ContentView()
}
