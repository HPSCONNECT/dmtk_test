# spec/lib/utils/compute_spec.rb
require 'rails_helper'

RSpec.describe Utils::Compute do
  describe '.compute_total_in_this_day' do
    subject { described_class.new(options, method).compute_total_in_this_day }
    let(:method) { "calendar" }

    context "when elements is empty" do
      let(:options) { { elements: {} } }
      it "returns 0" do
        expect(subject).to be 0
      end
    end

    context "when one hash" do
      let(:options) do
        {
          elements: {
            day: 2,
            details: [
              {
                group: "firstStart",
                volume: 3,
                tariff: 5000,
                type: "20FT Reefer",
                add_amount: 15000
              }
            ]
          }
        }
      end

      it 'returns one add_amount' do
        expect(subject).to eq 15000
      end
    end

    context "when two hash" do
      let(:options) do
        {
          elements: {
            day: 2,
            details: [
              {
                group: "firstStart",
                volume: 3,
                tariff: 5000,
                type: "20FT Reefer",
                add_amount: 15000
              },
              {
                group: "firstStart",
                volume: 2,
                tariff: 5000,
                type: "40FT HighCube Reefer",
                add_amount: 10000
              }
            ]
          }
        }
      end

      it 'retuns adding two add_amounts' do
        expect(subject).to eq 25000
      end
    end
  end

  describe '.build_element' do
    subject { described_class.new(options, method).build_element }
    let(:method) { "build_element" }

    context "consists each attribute in elements hash" do
      let(:options) do
        {
          tariff: {
            2 => [ 7750, 18600, 31000, 0 ],
            1 => [ 6750, 12600, 22000, 0 ]
          },
          range: {
            2 => [ [ 1, 4 ], [ 5, 9 ], [ 10, 999999 ], [ 0, 0 ] ],
            1 => [ [ 1, 5 ], [ 6, 11 ], [ 12, 999999 ], [ 0, 0 ] ]
          },
          billing_day: 1,
          type_volume_hash: {
            "2" => 1,
            "1" => 3
          },
          elements: {}
        }
      end
      it "having attributes in details" do
        expect(subject[:details].first[:group]).to eq "firstStart"
        expect(subject[:details].first[:volume]).to eq 1
        expect(subject[:details].first[:tariff]).to eq 7750
        expect(subject[:details].first[:type]).to eq "40FT DRY"
        expect(subject[:details].first[:add_amount]).to eq (1*7750)
        expect(subject[:details].last[:group]).to eq "firstStart"
        expect(subject[:details].last[:volume]).to eq 3
        expect(subject[:details].last[:tariff]).to eq 6750
        expect(subject[:details].last[:type]).to eq "20FT DRY"
        expect(subject[:details].last[:add_amount]).to eq (3*6750)
      end
    end

    context "boundary conditions" do
      let(:options) do
        {
          tariff: {
            2 => [ 7750, 18600, 31000, 0 ],
            1 => [ 6750, 12600, 22000, 0 ]
          },
          range: {
            2 => [ [ 1, 4 ], [ 5, 9 ], [ 10, 999999 ], [ 0, 0 ] ],
            1 => [ [ 1, 5 ], [ 6, 11 ], [ 12, 999999 ], [ 0, 0 ] ]
          },
          billing_day: 5,
          type_volume_hash: {
            "2" => 1,
            "1" => 3
          },
          elements: {}
        }
      end

      it "returns the edge" do
        expect(subject[:details].first[:group]).to eq "secondStart"
        expect(subject[:details].first[:tariff]).to eq 18600
      end
    end
  end

  describe '.group' do
    subject { described_class.new({ elements: [] }, "").group(arr, billing_day) }
    let(:arr) { [ 1, 5 ] }
    context "when the edge of arry[0]" do
      let(:billing_day) { 1 }
      it "returns Start" do
        expect(subject).to eq "Start"
      end
    end

    context "when the edge of arry[1]" do
      let(:billing_day) { 5 }
      it "returns Finish" do
        expect(subject).to eq "Finish"
      end
    end

    context "when inbetween arry" do
      let(:billing_day) { 3 }
      it "returns Between" do
        expect(subject).to eq "Between"
      end
    end
  end
end
