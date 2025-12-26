region = "us-east-1"
notification_email = "your-email@example.com"

event_rules = [
  {
    name        = "order-created"
    source      = ["my.application"]
    detail_type = ["OrderCreated"]
  },
  {
    name        = "order-updated"
    source      = ["my.application"]
    detail_type = ["OrderUpdated"]
  },
  {
    name        = "order-cancelled"
    source      = ["my.application"]
    detail_type = ["OrderCancelled"]
  },
  {
    name        = "order-failed"
    source      = ["my.application"]
    detail_type = ["OrderFailed"]
  },
  {
    name        = "payment-initiated"
    source      = ["my.application"]
    detail_type = ["PaymentInitiated"]
  },
  {
    name        = "payment-success"
    source      = ["my.application"]
    detail_type = ["PaymentSuccess"]
  },
  {
    name        = "payment-failed"
    source      = ["my.application"]
    detail_type = ["PaymentFailed"]
  },
  {
    name        = "shipment-created"
    source      = ["my.application"]
    detail_type = ["ShipmentCreated"]
  },
  {
    name        = "shipment-dispatched"
    source      = ["my.application"]
    detail_type = ["ShipmentDispatched"]
  },
  {
    name        = "shipment-delivered"
    source      = ["my.application"]
    detail_type = ["ShipmentDelivered"]
  },
  {
    name        = "shipment-failed"
    source      = ["my.application"]
    detail_type = ["ShipmentFailed"]
  },
  {
    name        = "refund-initiated"
    source      = ["my.application"]
    detail_type = ["RefundInitiated"]
  },
  {
    name        = "refund-completed"
    source      = ["my.application"]
    detail_type = ["RefundCompleted"]
  },
  {
    name        = "customer-created"
    source      = ["my.application"]
    detail_type = ["CustomerCreated"]
  },
  {
    name        = "customer-updated"
    source      = ["my.application"]
    detail_type = ["CustomerUpdated"]
  }
]

