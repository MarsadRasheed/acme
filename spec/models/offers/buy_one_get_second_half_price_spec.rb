require 'spec_helper'
require_relative '../../../lib/offers/buy_one_get_second_half_price'
require_relative '../../../lib/product'

RSpec.describe BuyOneGetSecondHalfPrice do
  let(:product1) { Product.new(code: 'R01', name: 'Red Widget', price: 32.95) }

  it 'applies BOGO half price correctly on two items' do
    offer = described_class.new('R01')
    items = [product1, product1]
    result = offer.apply(items)

    expect(result.size).to eq(2)
    expect(result[0].price).to eq(32.95)
    expect(result[1].price).to eq(16.475)
  end

  it 'leaves unmatched items untouched' do
    offer = described_class.new('R01')
    other_product = Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
    result = offer.apply([product1, other_product])

    expect(result.map(&:code)).to contain_exactly('R01', 'B01')
  end

  it 'raises if initialized with invalid code' do
    expect { described_class.new('') }.to raise_error(ArgumentError)
  end
end