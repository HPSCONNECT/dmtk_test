require 'rails_helper'

RSpec.describe "ComputingsController", type: :request do
  include ComputingSpecHelper
  let!(:carrier) { create(:carrier, name: "Carrier 1", active_flag: true) }
  let!(:carrier1) { create(:carrier, name: "Carrier 2", active_flag: true) }
  let!(:free_calc) do
    create(:free_calc,
           free_day: 3,
           calc_method: 0,
           start_count: 1,
           container_type: 1,
           carrier: carrier)
  end
  let!(:free_calc1) do
    create(:free_calc,
           free_day: 3,
           calc_method: 1,
           start_count: 2,
           container_type: 2,
           carrier: carrier1)
  end

  let!(:computing1) do
    create(:computing,
      range: "first",
      price: 4500,
      from: 1,
      to: 4,
      free_calc: free_calc
    )
  end

  let!(:computing2) do
    create(:computing,
      range: "second",
      price: 6000,
      from: 5,
      to: 7,
      free_calc: free_calc
    )
  end

  let!(:computing3) do
    create(:computing,
      range: "third",
      price: 9000,
      from: 8,
      to: 999999,
      free_calc: free_calc
    )
  end

  describe "GET /computings/index" do
    it "returns a successful response" do
      get root_path, params: { locale: 'en' }
      expect(response).to have_http_status(:ok)
    end

    it "includes the active carriers in the response body" do
      get root_path, params: { locale: 'en' }
      expect(response.body).to include(carrier.name, carrier1.name)
    end

    it "includes the start counts in the response body" do
      get root_path, params: { locale: 'en' }
      expect(response.body).to include("1", carrier.id.to_s)
      expect(response.body).to include("2", carrier1.id.to_s)
    end
  end

  describe "GET /computings/search" do
    let(:invalid_params1) do
      {
        start: "2024-12-20",
        finish: "2024-10-10",
        cntr_volume_set: { "1"=>[ "1" ] },
        port: "ALL",
        service: "ALL",
        carrier: "#{carrier.id}",
        free: "3"
      }
    end

    let(:invalid_params2) do
      {
        start: "2024-10-10",
        finish: "2024-12-10",
        cntr_volume_set: { "1"=>[ "1" ] },
        port: "ALL",
        service: "ALL",
        carrier: "#{carrier.id + 1}",
        free: "3"
      }
    end

    let(:invalid_params3) do
      {
        start: "Hello",
        finish: "2024-12-29",
        cntr_volume_set: { "1"=>[ "1" ] },
        port: "ALL",
        service: "ALL",
        carrier: "#{carrier.id}",
        free: "3"
      }
    end

    let(:invalid_params4) { nil }

    let(:valid_params_not_default) do
      {
        start: "2024-12-15",
        finish: "2024-12-29",
        cntr_volume_set: { "1"=>[ "1" ] },
        port: "ALL",
        service: "ALL",
        carrier: "#{carrier.id}",
        dem_det: "dem",
        language: "Japanese",
        free: "3"
      }
    end

    let(:valid_params_default) do
      {
        start: "2024-12-15",
        finish: "2024-12-29",
        cntr_volume_set: { "1"=>[ "1" ] },
        port: "ALL",
        service: "ALL",
        carrier: "#{carrier.id}",
        dem_det: "dem",
        language: "Japanese",
        free: "99"
      }
    end

    it "returns status 200 when the params are invalid" do
      get computings_search_path, params: invalid_params1, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Pick日が起算日よりも前に設定されてます")
    end

    it "returns status 200 when no records are found" do
      get computings_search_path, params: invalid_params2, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("データが揃ってません。船社条件かコンテナタイプを再選択してください。")
    end

    it "returns status 200 when invalid word is provided in Date" do
      get computings_search_path, params: invalid_params3, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("無効な日付形式が指定されています")
    end

    it "returns status 200 when params is nil" do
      get computings_search_path, params: invalid_params4, as: :json

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("入力データ異常")
    end

    it "returns a successful response with calendar and amount with default carrier tariff days" do
      get computings_search_path, params: valid_params_default, as: :json
      expect(response).to have_http_status(:ok)
      expect(json_response).to eq(expected_json)
    end

    it "returns a calendar and amount with user selected days" do
      get computings_search_path, params: valid_params_not_default, as: :json
      expect(json_response).to eq(expected_json)
    end

    context "when duplicated data with different free_day exists" do
      before {
        FreeCalc.destroy_all
        Computing.destroy_all

        calc1 = create(:free_calc,
          free_day: 10,
          calc_method: 1,
          start_count: 2,
          container_type: 1,
          carrier: carrier)

        create(:computing,
          range: "first",
          price: 4500,
          from: 1,
          to: 4,
          free_calc: calc1
        )
        calc2 = create(:free_calc,
          free_day: 5,
          calc_method: 1,
          start_count: 2,
          container_type: 1,
          carrier: carrier)

        create(:computing,
          range: "first",
          price: 4500,
          from: 1,
          to: 4,
          free_calc: calc2
        )
      }

      it "returns a successful response with errors" do
        get computings_search_path, params: valid_params_not_default, as: :json
        expect(response).to have_http_status(:ok)
        expect(response.body).to include("データ登録異常")
      end
    end
  end

  describe "GET /comutings" do
    it 'redirects to the same URL with locale set to "en" if locale is nil' do
      get root_path, params: { locale: nil }
      expect(request.params[:locale]).to eq('en')
      expect(response).to have_http_status(:ok)
    end

    it 'redirects to the same URL with locale set to "en" if locale is nil' do
      get computings_search_path, params: { locale: 'Fuga' }
      expect(request.params[:locale]).to eq('en')
      expect(response).to have_http_status(:ok)
    end

    it 'does not redirect if locale is allowed' do
      get root_path, params: { locale: 'ja' }

      expect(response).to have_http_status(:ok)
    end
  end
end
