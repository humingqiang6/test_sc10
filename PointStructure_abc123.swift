import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from this point to another point
    func distance(to otherPoint: Point) -> Double {
        let deltaX = self.x - otherPoint.x
        let deltaY = self.y - otherPoint.y
        return sqrt(deltaX * deltaX + deltaY * deltaY)
    }
    
    /// Returns a new point translated by the specified amounts
    func translated(dx: Double, dy: Double) -> Point {
        return Point(x: self.x + dx, y: self.y + dy)
    }
}

// Example usage:
let origin = Point() // (0.0, 0.0)
let pointA = Point(x: 3.0, y: 4.0)
let pointB = Point(x: 7.0, y: 1.0)

print("Point A: (\(pointA.x), \(pointA.y))")
print("Point B: (\(pointB.x), \(pointB.y))")
print("Distance between A and B: \(pointA.distance(to: pointB))")

let translatedPoint = pointA.translated(dx: 2.0, dy: -1.0)
print("Point A translated by (2.0, -1.0): (\(translatedPoint.x), \(translatedPoint.y))")