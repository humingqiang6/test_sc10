// order_processing_service_v2.thrift

namespace java com.example.orderservice
namespace php OrderService
namespace py order_service

// Определение структуры заказа
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Определение структуры элемента заказа
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Исключение для ошибок
exception OrderException {
  1: string message
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  i32 createOrder(1: Order order) throws (1: OrderException ex),

  // Получить заказ по ID
  Order getOrder(1: i32 orderId) throws (1: OrderException ex),

  // Обновить статус заказа
  void updateOrderStatus(1: i32 orderId, 2: string status) throws (1: OrderException ex),

  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),

  // Отменить заказ
  void cancelOrder(1: i32 orderId) throws (1: OrderException ex)
}