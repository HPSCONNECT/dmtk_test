# spec/lib/utils/amount_spec.rb
require 'rails_helper'

RSpec.describe Utils::Amount do
  describe '.generate' do
    subject { described_class.new(incurred_days, ranges, tariff, type_volume_hash).generate }

    context "when one container type in type_volume_hash" do
      let(:incurred_days) do
        (Date.today .. Date.today + 10.days).to_a
      end

      let(:ranges) do
        { 1=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ] }
      end

      let(:tariff) do
        { 1=>[ 4000, 8000, 16000, 0 ] }
      end

      let(:type_volume_hash) do
        { "1"=>1 }
      end

      it 'container type name in keys' do
        expect(subject.keys).to eq([ "20FT" ])
      end

      it 'attributes in values' do
        expect(subject["20FT"]).to eq({
          cntr_type: "20FT",
          first_days: 2,
          second_days: 5,
          third_days: 4,
          fourth_days: 0,
          first_tariff: tariff[1][0],
          second_tariff: tariff[1][1],
          third_tariff: tariff[1][2],
          fourth_tariff: tariff[1][3],
          volume: type_volume_hash["1"]
        })
      end
    end

    context "when multiple container types in type_volume_hash" do
      let(:incurred_days) do
        (Date.today .. Date.today + 10.days).to_a
      end

      let(:ranges) do
        { 1=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ],
         2=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ] }
      end

      let(:tariff) do
        { 1=>[ 4000, 8000, 16000, 0 ],
         2=>[ 6000, 10000, 22000, 0 ]
        }
      end

      let(:type_volume_hash) do
        { "1"=>1, "2"=>4 }
      end

      it 'container type name in keys' do
        expect(subject.keys).to eq([ "20FT", "40FT" ])
      end

      it 'attributes in values' do
        expect(subject["40FT"]).to eq({
          cntr_type: "40FT",
          first_days: 2,
          second_days: 5,
          third_days: 4,
          fourth_days: 0,
          first_tariff: tariff[2][0],
          second_tariff: tariff[2][1],
          third_tariff: tariff[2][2],
          fourth_tariff: tariff[2][3],
          volume: type_volume_hash["2"]
        })
      end
    end

    context "when incurred_days is empty" do
      let(:incurred_days) { [] }

      let(:ranges) do
        { 1=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ] }
      end

      let(:tariff) do
        { 1=>[ 4000, 8000, 16000, 0 ] }
      end

      let(:type_volume_hash) do
        { "1"=>1 }
      end

      it 'attributes in values' do
        expect(subject["20FT"]).to eq({
          cntr_type: "20FT",
          first_days: 0,
          second_days: 0,
          third_days: 0,
          fourth_days: 0,
          first_tariff: tariff[1][0],
          second_tariff: tariff[1][1],
          third_tariff: tariff[1][2],
          fourth_tariff: tariff[1][3],
          volume: type_volume_hash["1"]
        })
      end
    end

    context "when ranges has 4 arry" do
      let(:incurred_days) do
        (Date.today .. Date.today + 10.days).to_a
      end

      let(:ranges) do
        { 1=>[ [ 1, 2 ], [ 3, 5 ], [ 6, 9 ], [ 10, 999999 ] ] }
      end

      let(:tariff) do
        { 1=>[ 4000, 8000, 16000, 22000 ] }
      end

      let(:type_volume_hash) do
        { "1"=>1 }
      end

      it 'attributes in values' do
        expect(subject["20FT"]).to eq({
          cntr_type: "20FT",
          first_days: 2,
          second_days: 3,
          third_days: 4,
          fourth_days: 2,
          first_tariff: tariff[1][0],
          second_tariff: tariff[1][1],
          third_tariff: tariff[1][2],
          fourth_tariff: tariff[1][3],
          volume: type_volume_hash["1"]
        })
      end
    end
  end
end
