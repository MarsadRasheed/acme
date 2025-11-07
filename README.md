# 🧺 Basket Checkout System

A simple Ruby-based basket checkout system that calculates item totals, delivery charges, and applies promotional offers like **Buy One Get One Free** and **Buy one get Second Half Price**.

## 📦 Features

- Add products to a virtual shopping basket.
- Calculate subtotal, delivery, and total.
- Support for customizable delivery rules.
- Easily pluggable offers:
  - **Buy one get Second Half Price** on bulk purchases.
  - **Buy One Get One Free** (BOGOF) for selected products.

---

## 🔧 Requirements

- Ruby 3.0 or later
- Bundler (`gem install bundler` if not already installed)

---
### 🚀 Getting Started
1. Clone the Repository
```bash
git clone https://github.com/codebysalman360/acme_widget_basket.git
cd acme_widget_basket
```
2. Install Dependencies
```bash
bundle install
```
3. Run the Code
```bash
ruby setup.rb
```
4. Running the Test Suite
```bash
bundle exec rspec
```

### ✨ Design Approach
#### Object-Oriented Design
-	Basket: Maintains a list of items and calculates totals.
-	Product: Represents each purchasable item.
-	Offers: Encapsulated as pluggable rules (e.g. BuyOneGetOneFree, BuyOneGetSecondHalfPrice).
-	DeliveryCalculator: Handles delivery fee logic based on subtotal.
-	DeliveryRule: Handles delivery rules logic based on threasold and charge.

#### Extendability
-	Easily add new offer types by implementing an #apply(items) method.
-	Delivery rules and pricing strategies are decoupled from core basket logic.
#### Dependency Injection
- Basket gets injected with offers, delivery rules, etc.

