# spec/lib/utils/calc_method_spec.rb
require 'rails_helper'

RSpec.describe Utils::CalcMethod do
  describe '.generate_incurred_days' do
    subject { described_class.new(start_date, finish_date, calc_method, free_day).generate_incurred_days }
    let(:start_date) { Date.new(2024, 12, 30) }
    let(:finish_date) { Date.new(2025, 1, 10) }
    let(:free_day) { 3 }

    context "when it's calendar_day" do
      let(:calc_method) { 0 }
      it "generate array with start date + free_day to finish date" do
        expect(subject).to eq(
          ((start_date + free_day.day) .. finish_date).to_a
        )
      end
    end

    context "when it's working_day" do
      let(:calc_method) { 1 }
      it 'calculates incurred days with mocked sat_sun_holidays_count' do
        calc = Utils::CalcMethod.new(start_date, finish_date, calc_method, free_day)
        calc.instance_variable_set(:@sat_sun_holidays_count, 10)
        result = calc.generate_incurred_days
        expect(result).to eq((start_date + 10.days + free_day.days .. finish_date).to_a)
      end
    end

    context "when start date truns to be the date after finish date" do
      let(:start_date) { Date.new(2024, 12, 30) }
      let(:finish_date) { Date.new(2025, 1, 5) }
      let(:free_day) { 10 }
      let(:calc_method) { 0 }
      it "generate array with start date + free_day to finish date" do
        expect(subject).to be_empty
      end
    end
  end

  describe '.generate_count_start_date' do
    subject { described_class.new(start_date, finish_date, calc_method, free_day).generate_count_start_date }
    let(:start_date) { Date.new(2024, 12, 30) }
    let(:finish_date) { Date.new(2025, 1, 10) }
    let(:free_day) { 3 }

    context "when it's calendar_day" do
      let(:calc_method) { 0 }
      it "generate the first charged date" do
        expect(subject).to eq start_date + free_day.days - 1
      end
    end

    context "when it's working_day" do
      let(:calc_method) { 1 }
      it 'calculates incurred days with mocked sat_sun_holidays_count' do
        calc = Utils::CalcMethod.new(start_date, finish_date, calc_method, free_day)
        calc.instance_variable_set(:@sat_sun_holidays_count, 10)
        result = calc.generate_count_start_date
        expect(result).to eq(start_date + 10.days + free_day.days - 1)
      end
    end
  end
end
