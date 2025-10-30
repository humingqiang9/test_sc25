// Swift structure for a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    // Method to calculate distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Method to calculate distance to another point
    func distanceTo(_ otherPoint: Point) -> Double {
        let dx = self.x - otherPoint.x
        let dy = self.y - otherPoint.y
        return sqrt(dx * dx + dy * dy)
    }
    
    // Method to represent the point as a string
    func description() -> String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage:
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point(x: 0.0, y: 0.0)

print(point1.description()) // Output: Point(x: 3.0, y: 4.0)
print("Distance from origin: \(point1.distanceFromOrigin())") // Output: Distance from origin: 5.0
print("Distance between points: \(point1.distanceTo(point2))") // Output: Distance between points: 5.0