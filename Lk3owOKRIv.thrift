namespace java com.example.orderservice
namespace py order_service

// Типы данных для заказа
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Ответы для методов сервиса
struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

struct OrdersListResponse {
  1: bool success,
  2: string message,
  3: list<Order> orders
}

// Определение сервиса
service OrderService {
  // Создать новый заказ
  OrderResponse createOrder(1: Order order),
  
  // Получить заказ по ID
  OrderResponse getOrder(1: i32 orderId),
  
  // Обновить статус заказа
  OrderResponse updateOrderStatus(1: i32 orderId, 2: string newStatus),
  
  // Получить все заказы
  OrdersListResponse getAllOrders(),
  
  // Удалить заказ
  OrderResponse deleteOrder(1: i32 orderId)
}