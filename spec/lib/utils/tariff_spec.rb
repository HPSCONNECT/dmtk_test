# spec/lib/utils/compute_spec.rb
require 'rails_helper'

RSpec.describe Utils::Tariff do
  let!(:carrier){create(:carrier)}
  let!(:free_calc){create(:free_calc, free_day: 3, calc_method: 1, start_count: 1, container_type: 1, carrier_id: carrier.id)}
  describe '.tariff_table' do
    subject { described_class.new(records).tariff_table }
    let(:records) do
      data = {carrier: carrier.id, service: "all", port: "all"}
      container_types = [1]
      Computing.find_base_tariff(data, container_types)
    end

    context "when only one container type" do
      let!(:computing1){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "first", price: 12000)}
      let!(:computing2){create(:computing, from: 6, to: 9, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "second", price: 18000)}
      let!(:computing3){create(:computing, from: 10, to: 999999, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "third", price: 23000)}
      it "a pair of one key and value of array" do
        expect(subject).to eq({1=>[12000, 18000, 23000, 0]})
      end

      it "provides with price of each range" do
        expect(subject[1].first).to eq computing1.price
        expect(subject[1].second).to eq computing2.price
        expect(subject[1].third).to eq computing3.price
      end

      it "fills with 0 when no matching obj" do
        expect(subject[1].last).to eq 0
      end
    end

    context "when two container type" do
      let!(:computing1){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "first", price: 12000)}
      let!(:computing2){create(:computing, from: 6, to: 9, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "second", price: 18000)}
      let!(:computing3){create(:computing, from: 10, to: 999999, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "third", price: 23000)}
      let!(:free_calc_x){create(:free_calc, free_day: 3, calc_method: 1, start_count: 1, container_type: 2, carrier_id: carrier.id)}
      let!(:computing_w){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "first", price: 22000)}
      let!(:computing_x){create(:computing, from: 6, to: 9, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "first", price: 22000)}
      let!(:computing_y){create(:computing, from: 10, to: 14, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "second", price: 32000)}
      let!(:computing_z){create(:computing, from: 15, to: 999999, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "third", price: 46000)}
      let(:records) do
        data = {carrier: carrier.id, service: "all", port: "all"}
        container_types = [1,2]
        Computing.find_base_tariff(data, container_types)
      end

      it " has two pair of one key and value of array" do
        expect(subject.keys.length).to eq 2
      end

      it "has a value of array respectively" do
        expect(subject[1]).to eq [computing1.price, computing2.price, computing3.price, 0]
        expect(subject[2]).to eq [computing_w.price, computing_x.price, computing_y.price, computing_z.price]
      end
    end

    context "when only one computing" do
      let!(:computing1){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "first", price: 12000)}

      it "generates 4 numbers in array" do
        expect(subject[1].first).to eq computing1.price
        expect(subject[1].second).to eq 0
        expect(subject[1].third).to eq 0
        expect(subject[1].last).to eq 0
      end
    end
  end

  describe '.range_table' do
    subject { described_class.new(records).range_table }
    let!(:computing1){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "first", price: 12000)}
    let!(:computing2){create(:computing, from: 6, to: 9, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "second", price: 18000)}
    let!(:computing3){create(:computing, from: 10, to: 999999, carrier_id: carrier.id, free_calc_id: free_calc.id, range: "third", price: 23000)}
    let!(:free_calc_x){create(:free_calc, free_day: 3, calc_method: 1, start_count: 1, container_type: 2, carrier_id: carrier.id)}
    let!(:computing_w){create(:computing, from: 1, to: 5, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "first", price: 22000)}
    let!(:computing_x){create(:computing, from: 6, to: 9, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "first", price: 22000)}
    let!(:computing_y){create(:computing, from: 10, to: 14, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "second", price: 32000)}
    let!(:computing_z){create(:computing, from: 15, to: 999999, carrier_id: carrier.id, free_calc_id: free_calc_x.id, range: "third", price: 46000)}
    let(:records) do
      data = {carrier: carrier.id, service: "all", port: "all"}
      container_types = [1]
      Computing.find_base_tariff(data, container_types)
    end

    it "transforms a pair of one key and value of array" do
      expect(subject).to eq(
          { 1=>[[computing1.from, computing1.to],
            [computing2.from, computing2.to],
            [computing3.from, computing3.to],
            [0,0]]
          })
    end

    context "when only one container type in query" do
      it "only assigned container type is transformed" do
        expect(subject.keys.length).to eq 1
      end
    end
  end
end
