require_relative 'lib/product'
require_relative 'lib/delivery_rule'
require_relative 'lib/delivery_calculator'
require_relative 'lib/basket'
require_relative 'lib/invoice'
require_relative 'lib/offers/buy_one_get_second_half_price'
require_relative 'lib/offers/buy_one_get_one_free'

catalog = [
  Product.new(code: 'R01', name: 'Red Widget', price: 32.95),
  Product.new(code: 'G01', name: 'Green Widget', price: 24.95),
  Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
]

delivery_rules = [
  DeliveryRule.new(threshold: 90, charge: 0.0),   # Free delivery for ≥ $90
  DeliveryRule.new(threshold: 50, charge: 2.95),  # $2.95 for ≥ $50 and < $90
  DeliveryRule.new(threshold: 0,  charge: 4.95)   # $4.95 for < $50
]

delivery_calculator = DeliveryCalculator.new(delivery_rules)
offers = [BuyOneGetSecondHalfPrice.new('R01')]
basket = Basket.new(products: catalog, delivery_calculator: delivery_calculator, offers: offers)

# Results

examples = {
  %w[B01 G01] => 37.85,
  %w[R01 R01] => 54.37,
  %w[R01 G01] => 60.85,
  %w[B01 B01 R01 R01 R01] => 98.27
}

invoice = Invoice.new
examples.each_with_index do |(product_codes, _), index|
  basket = Basket.new(products: catalog, delivery_calculator: delivery_calculator, offers: offers)
  product_codes.each { |code| basket.add(code) }

  invoice.print(basket, title: "=== Basket ##{index + 1} (#{product_codes.join(', ')}) ===")
end

new_offers = [BuyOneGetOneFree.new(['G01', 'R01'])]
new_offers_examples = {
  %w[G01 G01] => 54.85,
  %w[G01 G01 R01 R01] => 60.85
}

new_offers_examples.each_with_index do |(product_codes, _), index|
  basket = Basket.new(products: catalog, delivery_calculator: delivery_calculator, offers: new_offers)
  product_codes.each { |code| basket.add(code) }

  invoice.print(basket, title: "=== Basket ##{index + 1} (#{product_codes.join(', ')}) ===")
end
