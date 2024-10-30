import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  addCondition(event) {
    // データ属性からカウントを取得
    const button = event.currentTarget;
    let count = parseInt(button.dataset.count, 10);

    // カウントをインクリメント
    count += 1;

    // data-count 属性を更新
    button.dataset.count = count;
    
    // カウントを使用して条件を追加
    console.log("Current count:", count);

    `<div>
      <label for="company_company_financial_bank_info">Bank info</label>
      <input type="text" name="dem_contract[sp_name][bank_info]" id="company_company_financial_bank_info" />
    </div>
    `
    $("#add_condition").append(`<div><input type="text" name="dem_contract[sp_name${count}]" id="dem_contract_sp_name"></div>`)
  }
}
