class Basket
  def initialize(products: ,delivery_calculator: , offers:)
    @products = products
    @delivery_calculator = delivery_calculator
    @offers = offers
    @items = []
  end

  def add(product_code)
    product = @products.find {|p| p.code.casecmp?(product_code)}
    raise "Unknown Product: #{product_code}" unless product
    @items << product
  end

  def total
    original_total = @items.sum(&:price)
    discounted_items = @offers.inject(@items) { |items, offer| offer.apply(items) }
    subtotal = discounted_items.sum(&:price)
    discount = original_total - subtotal
    delivery_fee = @delivery_calculator.delivery_charge(subtotal)

    total = subtotal + delivery_fee

    item_lines = discounted_items.map do |item|
      {
        name: item.name,
        code: item.code,
        price: item.price
      }
    end
    {
      items: item_lines,
      subtotal: subtotal,
      discount: discount,
      delivery: delivery_fee,
      total: total.round(2)
    }
  end
end