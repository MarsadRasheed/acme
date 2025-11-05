class BuyOneGetOneFree < Offer
  def initialize(target_codes)
    raise ArgumentError, "Product code must be a non-empty Array" unless target_codes.is_a?(Array) && !target_codes.compact.empty?
    @target_codes = target_codes
  end

  def apply(items)
    grouped = items.group_by(&:code)
    processed = []

    grouped.each do |code, group_items|
      if @target_codes.include?(code)
        group_items.each_slice(2) do |first, second|
          processed << first
          if second
            processed << Product.new(
              code: second.code,
              name: second.name,
              price: 0.0
            )
          end
        end
      else
        processed.concat(group_items)
      end
    end
    processed
  end
end
