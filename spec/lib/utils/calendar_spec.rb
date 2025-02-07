# spec/lib/utils/calendar_spec.rb
require 'rails_helper'

RSpec.describe Utils::Calendar do
  describe '.generate_incurred_days' do
    subject { described_class.new(tariff, range, days_in_cy, count_start_date, free_day, start_date, finish_date, type_volume_hash, calc_method).generate }
    let(:tariff) do
      { 1=>[ 4000, 8000, 16000, 0 ] }
    end

    let(:range) do
      { 1=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ] }
    end

    let(:days_in_cy) do
      [ "2024-12-09", "2024-12-10", "2024-12-11", "2024-12-12", "2024-12-13", "2024-12-14", "2024-12-15", "2024-12-16", "2024-12-17", "2024-12-18", "2024-12-19" ]
    end

    let(:count_start_date) { Date.new(2024, 12, 16) }
    let(:free_day) { 7 }
    let(:start_date) { Date.new(2024, 12, 9) }
    let(:finish_date) { Date.new(2024, 12, 19) }
    let(:type_volume_hash) { { "1"=>1 } }
    let(:calc_method) { "0" }

    it "each days_in_cy date in key" do
      expect(subject.keys).to eq days_in_cy
    end

    context "from the first date of days_in_cy to count_start_date" do
      it "compute_total_by_the_day is 0" do
        [ "2024-12-09", "2024-12-10", "2024-12-11", "2024-12-12",
         "2024-12-13", "2024-12-14", "2024-12-15" ].each do |date|
          expect(subject[date][:compute_total_by_the_day]).to eq 0
        end
      end

      it "day is nil" do
        [ "2024-12-09", "2024-12-10", "2024-12-11", "2024-12-12",
         "2024-12-13", "2024-12-14", "2024-12-15" ].each do |date|
          expect(subject[date][:compute_elements][:day]).to be_nil
        end
      end

      it "type is string" do
        expect(subject["2024-12-16"][:compute_elements][:details].first[:type]).to eq "20FT DRY"
      end

      it "classified as freeStart group" do
        expect(subject["2024-12-09"][:compute_elements][:details].first[:group]).to eq "freeStart"
      end

      it "classified as freeBetween group" do
        [ "2024-12-10", "2024-12-11", "2024-12-12",
         "2024-12-13", "2024-12-14" ].each do |date|
          expect(subject[date][:compute_elements][:details].first[:group]).to eq "freeBetween"
        end
      end

      it "classified as freeFinish group" do
        expect(subject["2024-12-15"][:compute_elements][:details].first[:group]).to eq "freeFinish"
      end
    end

    context "from the count_start_date to finish_date" do
      it "counting up 'day' from count_start_date to finish date" do
        [ "2024-12-16", "2024-12-17", "2024-12-18", "2024-12-19" ].each.with_index(1) do |date, index|
           expect(subject[date][:compute_elements][:day]).to eq index
        end
      end

      it "classified as firstStart group" do
        expect(subject["2024-12-16"][:compute_elements][:details].first[:group]).to eq "firstStart"
      end

      it "classified as firstFinish group" do
        expect(subject["2024-12-17"][:compute_elements][:details].first[:group]).to eq "firstFinish"
      end

      it "classified as SecondStart group" do
        expect(subject["2024-12-18"][:compute_elements][:details].first[:group]).to eq "secondStart"
      end

      it "classified as SecondBetween group" do
        expect(subject["2024-12-19"][:compute_elements][:details].first[:group]).to eq "secondBetween"
      end

      it "counting up 'compute_total_by_the_day' by add_amount" do
        expect(subject["2024-12-19"][:compute_total_by_the_day]).to eq(
          subject["2024-12-16"][:compute_elements][:details].first[:add_amount] +
          subject["2024-12-17"][:compute_elements][:details].first[:add_amount] +
          subject["2024-12-18"][:compute_elements][:details].first[:add_amount] +
          subject["2024-12-19"][:compute_elements][:details].first[:add_amount]
        )
      end
    end

    context "two types of containers" do
      let(:tariff) do
        { 1=>[ 4000, 8000, 16000, 0 ], 2=>[ 6000, 11000, 21000, 0 ] }
      end

      let(:range) do
        { 1=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ], 2=>[ [ 1, 2 ], [ 3, 7 ], [ 8, 999999 ], [ 0, 0 ] ] }
      end

      let(:type_volume_hash) { { "1"=>1, "2"=>3 } }

      it "add_amount is tariff x volume" do
        expect(subject["2024-12-16"][:compute_elements][:details].second[:add_amount]).to eq(
          tariff[2][0]*type_volume_hash["2"]
        )
      end

      it "details has two hash" do
        expect(subject["2024-12-16"][:compute_elements][:details].length).to eq 2
      end
    end
  end
end
