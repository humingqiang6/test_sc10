namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
    1: i32 productId,
    2: string productName,
    3: i32 quantity,
    4: double price
}

// Define an order
struct Order {
    1: i64 orderId,
    2: string customerName,
    3: string customerEmail,
    4: list<OrderItem> items,
    5: double totalAmount,
    6: string status,
    7: i64 createdAt
}

// Define possible exceptions
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

// Define the service
service OrderService {
    // Create a new order
    Order createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
    
    // List all orders for a customer
    list<Order> getOrdersByCustomer(1: string customerEmail),
    
    // Cancel an order
    bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}