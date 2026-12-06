# Retail Sales - Findings

Computed from `data/raw/retail_sales.csv` (80,000 orders, synthetic).

## Headline numbers

- Total net revenue: 15,987,954,070
- Average order value: 199,849.43
- Orders: 80,000 | Customers: 18,716
- Overall return rate: 8.06% (6,450 / 80,000)

## Return rate by category

| Category        | Orders | Returned | Return rate |
|-----------------|-------:|---------:|------------:|
| Clothing        | 10,073 |      858 |       8.52% |
| Electronics     |  9,945 |      819 |       8.24% |
| Books           | 10,056 |      828 |       8.23% |
| Sports          | 10,047 |      817 |       8.13% |
| Food & Beverage | 10,017 |      812 |       8.11% |
| Toys            |  9,876 |      790 |       8.00% |
| Health & Beauty | 10,119 |      798 |       7.89% |
| Home & Kitchen  |  9,867 |      728 |       7.38% |

## Delivery time vs returns

- delivery_days: mean 7.51 (range 1-14)
- Pearson correlation with return flag: **0.000855** (effectively zero)

## Interpretation and limitations

- Return rates differ by only ~1.1 percentage points across categories.
- Delivery time does not explain returns in this dataset.
- The dataset is synthetic with an unrealistic 220-year date range; do not draw
  real-world or seasonal conclusions.