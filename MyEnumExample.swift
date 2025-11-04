// Swift enum with associated values
enum NetworkResponse {
    case success(data: Data)
    case error(message: String, code: Int)
    case loading(progress: Double)
    case noData
}

// Example usage
let response = NetworkResponse.success(data: Data())
let errorResponse = NetworkResponse.error(message: "Connection failed", code: 404)
let loadingResponse = NetworkResponse.loading(progress: 0.5)

print(response)
print(errorResponse)
print(loadingResponse)