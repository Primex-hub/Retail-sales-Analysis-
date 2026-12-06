# Dataset

`raw/retail_sales.csv` - 80,000 retail orders (one row per order; `order_id` unique).

## Provenance (synthetic)

This dataset is **synthetic/generated**, not a real retailer export:

- Customer emails use IANA-reserved domains (`example.com`, `example.org`,
  `example.net`), so they are not real personal data.
- `order_date` runs from 2022-05-17 to **2241-05-28**, with about 365 rows per
  year for ~220 years - an artifact of random date generation.
- Categories (8) and payment methods (6) are almost perfectly uniform.

Use results as a demonstration of method, not as real business findings.
If you replace this with real data, remove the `customer_email` column (or
anonymise it) before publishing.

## Columns

order_id, customer_id, customer_name, customer_email, product_name, category,
region, state, quantity, unit_price, discount_rate, net_revenue, payment_method,
order_date, delivery_days, returned, salesperson_id.

## License

Same as the project (MIT). The synthetic data may be reused freely.