# 🥪 The Jaffle Shop 🦘

_powered by the dbt Fusion engine_

A sandbox dbt project for a fictional restaurant, the Jaffle Shop, that serves [jaffles](https://en.wikipedia.org/wiki/Pie_iron). It transforms raw, seeded customer and order data into clean, tested marts ready for analytics.

## Project structure

```
jaffle_shop/
├── seeds/                        # Raw CSV source data, loaded via `dbt seed`
│   ├── raw_customers.csv
│   ├── raw_orders.csv
│   ├── raw_items.csv
│   ├── raw_products.csv
│   ├── raw_stores.csv
│   └── raw_supplies.csv
├── models/
│   ├── staging/                  # 1:1 views over raw sources
│   │   ├── __src_.yml             # source definitions (raw.jaffle_shop)
│   │   ├── stg_customers.sql
│   │   └── stg_orders.sql
│   └── marts/                    # Business-ready tables
│       ├── orders.sql             # One row per order, enriched with customer info
│       ├── customers_without_orders.sql  # Customers who have never ordered
│       └── orders.yml             # Tests & docs for mart models
└── macros/
    └── cents_to_dollars.sql       # Cross-adapter macro to convert cents to dollars
```

## Data flow

1. **Seeds** load raw customer and order data into the warehouse.
2. **Staging models** (`stg_customers`, `stg_orders`) select directly from the `raw.jaffle_shop` sources with no transformation, materialized as views.
3. **Mart models** join staging models into analytics-ready tables:
   - `orders` — every order enriched with the customer's name and current status.
   - `customers_without_orders` — customers who have never placed an order.

Data tests are defined in `models/marts/orders.yml`, covering primary/foreign key integrity (`unique`, `not_null`, `relationships`) and valid order statuses (`accepted_values`).

## Getting started

1. Set up your database connection in `~/.dbt/profiles.yml` (or run `dbt init`, which does this for you).
2. Install package dependencies:
   ```
   dbt deps
   ```
3. Load the seed data:
   ```
   dbt seed
   ```
4. Build the project:
   ```
   dbt build
   ```

This seeds the raw data, runs all models, and executes all tests in one command.

## Dependencies

- [`dbt-labs/dbt_utils`](https://github.com/dbt-labs/dbt-utils) (`>=1.3.0`)

## Learn more

New to dbt? Start with [dbt Learn](https://learn.getdbt.com/) — a free, interactive way to get up to speed.
