// Order Processing Service Definition
namespace java com.example.orderservice
namespace cpp order.service
namespace py order_service

// Enum for order status
enum OrderStatus {
    PENDING = 0,
    CONFIRMED = 1,
    PROCESSING = 2,
    SHIPPED = 3,
    DELIVERED = 4,
    CANCELLED = 5
}

// Struct for item in an order
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

// Struct for order
struct Order {
    1: i64 order_id,
    2: string customer_id,
    3: list<OrderItem> items,
    4: double total_amount,
    5: OrderStatus status,
    6: i64 timestamp
}

// Exception for order not found
exception OrderNotFoundException {
    1: string message
}

// Exception for invalid order
exception InvalidOrderException {
    1: string message
}

// Main service definition
service OrderService {
    // Create a new order
    i64 createOrder(1: Order order) throws (1: InvalidOrderException e),

    // Get order by ID
    Order getOrder(1: i64 order_id) throws (1: OrderNotFoundException e),

    // Update order status
    bool updateOrderStatus(1: i64 order_id, 2: OrderStatus status) throws (1: OrderNotFoundException e),

    // Cancel order
    bool cancelOrder(1: i64 order_id) throws (1: OrderNotFoundException e),

    // List orders for a customer
    list<Order> getOrdersByCustomer(1: string customer_id),

    // Get all orders
    list<Order> getAllOrders()
}