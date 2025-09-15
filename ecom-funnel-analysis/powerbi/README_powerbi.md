# Power BI Setup (Funnel + Trends)

1. Open Power BI Desktop and **Get Data → Text/CSV** for these files:
   - `data/events.csv`
   - `data/products.csv`
   - `data/orders.csv`
   - (optional) `data/users.csv`

2. **Modeling**:
   - Set relationships:
     - `events.user_id` → `users.user_id`
     - `events.product_id` → `products.product_id`
     - `orders.session_id` → `events.session_id` (many-to-one)
   - Ensure `event_time` / `order_time` are **Date/Time** type.
   - Create a **Calendar table** (Power BI) for date hierarchies.

3. **Measures (DAX)** examples:
```DAX
Sessions Viewed := DISTINCTCOUNT(events[session_id])

Sessions Added := 
CALCULATE(DISTINCTCOUNT(events[session_id]), FILTER(events, events[event_type] = "add_to_cart"))

Sessions Checkout := 
CALCULATE(DISTINCTCOUNT(events[session_id]), FILTER(events, events[event_type] = "checkout"))

Sessions Purchased := 
CALCULATE(DISTINCTCOUNT(events[session_id]), FILTER(events, events[event_type] = "purchase"))

View→ATC % := DIVIDE([Sessions Added], [Sessions Viewed])
ATC→Checkout % := DIVIDE([Sessions Checkout], [Sessions Added])
Checkout→Purchase % := DIVIDE([Sessions Purchased], [Sessions Checkout])
View→Purchase % := DIVIDE([Sessions Purchased], [Sessions Viewed])

Revenue (Approx) := SUMX( FILTER(events, events[event_type]="purchase"),
                          RELATED(products[price]) )
```

4. **Visuals**:
   - **Funnel** visual with measures (Viewed → Added → Checkout → Purchased)
   - **Line chart**: Month on X-axis, `Revenue (Approx)` by `products[category]` as legend.
   - **Bar chart**: `source` on axis, `View→Purchase %` as value.
   - **Slicers**: `country`, `device`, `category`, `acq_channel`.

5. Export screenshots of each visual to `screenshots/`.