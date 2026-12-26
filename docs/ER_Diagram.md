# Little Lemon ER Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ BOOKINGS : makes
    CUSTOMERS {
        INT CustomerID PK
        VARCHAR FullName
        VARCHAR Email
    }
    BOOKINGS {
        INT BookingID PK
        INT CustomerID FK
        DATE BookingDate
        INT TableNumber
    }
    ORDER_SUMMARY {
        INT OrderID PK
        INT Quantity
    }
```

`OrderSummary` is kept separate from the supplied Excel `Orders` worksheet.
The Excel worksheet is the dataset for Tableau analysis; `OrderSummary` is a
small relational table used by the `GetMaxQuantity()` stored procedure.
