require 'spec_helper'
require_relative '../../lib/delivery_rule'

RSpec.describe DeliveryRule do
  it 'initializes with valid values' do
    rule = DeliveryRule.new(threshold: 50, charge: 2.95)
    expect(rule.threshold).to eq(50)
    expect(rule.charge).to eq(2.95)
  end

  it 'raises error if threshold is non-numeric' do
    expect {
      DeliveryRule.new(threshold: 'fifty', charge: 2.95)
    }.to raise_error(ArgumentError)
  end

  it 'raises error if charge is negative' do
    expect {
      DeliveryRule.new(threshold: 50, charge: -2.95)
    }.to raise_error(ArgumentError)
  end
end
