require_relative '../offer'

class BuyOneGetSecondHalfPrice < Offer
  def initialize(target_code)
    raise ArgumentError, "Product code must be a non-empty string" unless target_code.is_a?(String) && !target_code.strip.empty?
    @target_code = target_code
  end

  def apply(items)
    #filter items from the bucket that matches with the offerd product's code
    matched, others = items.partition { |item| item.code == @target_code }
    
    discounted = []
    matched.each_slice(2) do |first, second|
      discounted << first
      if second
        discounted << Product.new(
          code: second.code,
          name: second.name,
          price: (second.price / 2.0)
        )
      end
    end
    discounted + others
  end
end