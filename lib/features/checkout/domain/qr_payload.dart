/// Что закодировано в QR оплаты (README, «Оплата»): ссылка
/// `evrika://pay/<orderId>`, которую «открыло бы» приложение банка.
String qrPaymentPayload(String orderId) => 'evrika://pay/$orderId';
