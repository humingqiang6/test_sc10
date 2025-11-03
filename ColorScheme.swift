// Enum with associated values representing different color schemes
enum ColorScheme {
    case rgb(Int, Int, Int)
    case hsl(Double, Double, Double)
    case named(String)
    case hex(String)
    case custom(String, [String: Any])
}

// Example usage:
let red = ColorScheme.rgb(255, 0, 0)
let vibrantBlue = ColorScheme.hsl(240.0, 1.0, 0.5)
let themeColor = ColorScheme.named("primary")
let customColor = ColorScheme.custom("user_defined", ["brightness": 0.8, "saturation": 0.6])