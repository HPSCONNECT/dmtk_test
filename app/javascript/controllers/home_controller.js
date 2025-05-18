import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr";
import { Japanese } from "flatpickr/dist/l10n/ja";
import holiday_jp from '@holiday-jp/holiday_jp';

export default class extends Controller {
  static targets = ["finish", "start"]

  initialize() {
    const currentURL = window.location.href;
    const lastTwoChars = currentURL.slice(-2);
    let labels = {}
    if(lastTwoChars == 'ja'){
      labels = localeDataJA.js
    } else {
      labels = localeDataEN.js
    }

    this.dem_name = labels.dem_total
    this.det_name = labels.det_total
    this.weeks = labels.weeks
    this.pls_select = labels.pls_select
    this.month_array = labels.month_array
    this.free_time = labels.free_time
    this.start_date = labels.start_date
    this.finish_date = labels.finish_date
    this.language = labels.language
    this.delete_btn = labels.delete_btn
    this.add_btn = labels.add_btn
    let wanhai_port_1 = labels.wanhai_port_1
    let wanhai_port_2 = labels.wanhai_port_2
    let ts_port_1 = labels.ts_port_1
    let ts_port_2 = labels.ts_port_2
    let jj_port_1 = labels.jj_port_1
    let jj_port_2 = labels.jj_port_2
    let hmm_port_1 = labels.hmm_port_1
    let hmm_port_2 = labels.hmm_port_2
    let heunga_port_1 = labels.heunga_port_1
    let heunga_port_2 = labels.heunga_port_2
    let hapag_port_1 = labels.hapag_port_1
    let hapag_port_2 = labels.hapag_port_2
    let cosco_service_1 = labels.cosco_service_1
    let cosco_service_2 = labels.cosco_service_2
    this.date_error = labels.errors.date
    this.cntr_type_error = labels.errors.cntr_type
    this.det_cma_cntr_type_error = labels.errors.det_cma_cntr_type
    this.label_sets = labels

    const today= new Date();
    const holidays = holiday_jp.between(new Date(today.getFullYear() -3, today.getMonth(), 1), new Date(today.getFullYear() +3, today.getMonth() + 1, 0));
    holidays.push(
      {date: new Date(today.getFullYear() -3, 0, 2)},
      {date: new Date(today.getFullYear() -3, 0, 3)},
      {date: new Date(today.getFullYear() -3, 0, 4)},
      {date: new Date(today.getFullYear() -2, 0, 2)},
      {date: new Date(today.getFullYear() -2, 0, 3)},
      {date: new Date(today.getFullYear() -2, 0, 4)},
      {date: new Date(today.getFullYear() -1, 0, 2)},
      {date: new Date(today.getFullYear() -1, 0, 3)},
      {date: new Date(today.getFullYear() -1, 0, 4)},
      {date: new Date(today.getFullYear(), 0, 2)},
      {date: new Date(today.getFullYear(), 0, 3)},
      {date: new Date(today.getFullYear(), 0, 4)},
      {date: new Date(today.getFullYear() +3, 0, 2)},
      {date: new Date(today.getFullYear() +3, 0, 3)},
      {date: new Date(today.getFullYear() +3, 0, 4)},
      {date: new Date(today.getFullYear() +2, 0, 2)},
      {date: new Date(today.getFullYear() +2, 0, 3)},
      {date: new Date(today.getFullYear() +2, 0, 4)},
      {date: new Date(today.getFullYear() +1, 0, 2)},
      {date: new Date(today.getFullYear() +1, 0, 3)},
      {date: new Date(today.getFullYear() +1, 0, 4)},
      {date: new Date(today.getFullYear() -3, 11, 32)},
      {date: new Date(today.getFullYear() -2, 11, 32)},
      {date: new Date(today.getFullYear() -1, 11, 32)},
      {date: new Date(today.getFullYear() +3, 11, 32)},
      {date: new Date(today.getFullYear() +2, 11, 32)},
      {date: new Date(today.getFullYear() +1, 11, 32)},
      {date: new Date(today.getFullYear() +0, 11, 32)}
    )

    const dates = $.map(holidays, function(holiday) {
      return new Date(holiday.date).toISOString().split('T')[0].toString();  // Dateオブジェクトを文字列に変換して日付部分のみ取得
    });
    this.holidays = dates

    const dryValueArr = [1,2,3]
    const reeferValueArr = [4,5]
    const openTopValueArr = [6,7]
    const flatRackValueArr = [8,9]

    const valueMapping = {
      0: dryValueArr,
      1: reeferValueArr,
      2: openTopValueArr,
      3: flatRackValueArr
    };
    this.valueMapping = valueMapping

    const containerOptions = [
      { value: "", text: `${labels.pls_select}`, class: "typeSelectOption", group: "emptyGroup"} ,
      { value: "1", text: "20FT DRY",class: "typeSelectOption", group: "dryGroup" },
      { value: "2", text: "40FT DRY", class: "typeSelectOption", group: "dryGroup" },
      { value: "3", text: "40FT HighCube DRY", class: "typeSelectOption", group: "dryGroup" },
      { value: "4", text: "20FT Reefer", class: "typeSelectOption", group: "rfGroup" },
      { value: "5", text: "40FT HighCube Reefer", class: "typeSelectOption", group: "rfGroup" },
      { value: "6", text: "20FT OpenTop", class: "typeSelectOption", group: "otGroup" },
      { value: "7", text: "40FT OpenTop", class: "typeSelectOption", group: "otGroup" },
      { value: "8", text: "20FT FlatRack", class: "typeSelectOption", group: "frGroup" },
      { value: "9", text: "40FT FlatRack", class: "typeSelectOption", group: "frGroup" }
    ];
    this.containerOptions = containerOptions

    const calendarLabels = {
      freeStart: labels.free_time,
      firstStart: labels.excess_days + "&#x2460;",
      secondStart: labels.excess_days + "&#x2461;",
      thirdStart: labels.excess_days + "&#x2462;",
      fourthStart: labels.excess_days + "&#x2463;"
    };
    this.calendarLabels = calendarLabels

    const defaultPortOption = `<option id="default_port_option">ALL</option>`;
    const optionWanhai = `
      <option id="port_optional" value="Tokyo&Osaka">${wanhai_port_1}</option>
      <option id="port_optional" value="Except Tokyo&Osaka">${wanhai_port_2}</option>
    `;
    const optionJinJiang = `
      <option id="port_optional" value="Except Naha">${jj_port_2}</option>
      <option id="port_optional" value="Naha">${jj_port_1}</option>
      `;
    const optionHMM = `
      <option id="port_optional" value="Except Naha">${hmm_port_2}</option>
      <option id="port_optional" value="Naha">${hmm_port_1}</option>
    `;
    const optionHeunga = `
      <option id="port_optional" value="Except Naha">${heunga_port_2}</option>
      <option id="port_optional" value="Naha">${heunga_port_1}</option>
    `;
    const optionHapag = `
      <option id="port_optional" value="Except Nagoya">${hapag_port_2}</option>
      <option id="port_optional" value="Nagoya">${hapag_port_1}</option>
    `;
    const optionTS = `
      <option id="port_optional" value="Tokyo&Osaka">${ts_port_1}</option>
      <option id="port_optional" value="Except Tokyo&Osaka">${ts_port_2}</option>
    `;
    const optionCosco = `
      <option id="service_optional" value="Japan China Service">${cosco_service_1}</option>
      <option id="service_optional" value="Except Japan China Service">${cosco_service_2}</option>
    `;
    const defaultServiceOption = `<option id="default_service_option">ALL</option>`;
    this.defaultPortOption = defaultPortOption
    this.optionWanhai = optionWanhai
    this.optionJinJiang = optionJinJiang
    this.optionHMM = optionHMM
    this.optionHeunga = optionHeunga
    this.optionHapag = optionHapag
    this.optionCosco = optionCosco
    this.optionTS = optionTS
    this.defaultServiceOption = defaultServiceOption
  }

  connect(){
    let holidays = this.holidays
    let start_date = this.start_date
    let finish_date = this.finish_date
    let language = this.language

    flatpickr(this.startTarget,{
      locale: language === "Japanese" ? Japanese : null,
      onChange: (selectedDates, dateStr, instance)=>{
        triggerFinishDatepicker(this.finishTarget, selectedDates)
      },
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      },
      onReady: function (selectedDates, dateStr, instance) {
        addHtml(instance, start_date)
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      },
      onMonthChange: function (selectedDates, dateStr, instance) {
        addHtml(instance, start_date)
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      }
    });

    flatpickr(this.finishTarget,{
      locale: language === "Japanese" ? Japanese : null,
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      },
      onReady: function (selectedDates, dateStr, instance) {
        addHtml(instance, finish_date)
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      },
      onMonthChange: function (selectedDates, dateStr, instance) {
        addHtml(instance, finish_date)
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      }
    });

    function addHtml(instance, string){
      const $monthElement = $(instance.calendarContainer).find(".flatpickr-month");
      if ($monthElement) {
        const htmlElement = `<div class="addFlatPickerTag">${string}</div>`
        $monthElement.append(htmlElement)
      }
    }

    function addColor(dayElem){
      var dayOfWeek = dayElem.dateObj.getDay();
      switch( dayOfWeek ){
      case 0: $(dayElem).addClass('sunday'); break;
      case 6: $(dayElem).addClass('saturday'); break;
      }
      var ymd = YMD(dayElem.dateObj);
      if( holidays.includes(ymd) ) {
        $(dayElem).removeClass('saturday')
        $(dayElem).addClass('holiday')
      };
    }

    function YMD( d ){
      var Y = d.getFullYear();
      var M = d.getMonth() + 1;
      var D = d.getDate();
      return [Y, ('0' + M).slice(-2), ('0' + D).slice(-2)].join('-');
    }

    function triggerFinishDatepicker(trigger, startDate){
      const theDate = new Date(startDate[0]);
      flatpickr(trigger, {
        minDate: theDate,
        locale: Japanese,
        onDayCreate: function(dObj, dStr, fp, dayElem){
          addColor(dayElem)
        }
      });  
      trigger.click();
    }

    const date = new Date();
    let year = date.getFullYear();
    let month = date.getMonth() + 1;
    const config = {
      show: 1,
      build: "new"
    };
    this.update(year, month, config, holidays);
  }

  caledarAhead(){
    this.changeCalendar("next")
  }

  caledarBehind(){
    this.changeCalendar("prev")
  }

  changeCalendar(to){
    var currentItem = $('.slide.current');
    var str = currentItem.attr("id");
    var number = Number(str.match(/_(\d+)$/)[1]);
    var theNumber = to == "next" ? number + 1 : number - 1
    var presence = $(`#month_${theNumber}`).length > 0
    currentItem.removeClass('current');
    presence ? $(`#month_${theNumber}`).addClass('current') : $("#month_0").addClass('current')
  }

  setExceptionByCarrier(event) {
    const carrier = event === "default" ? event : event.target.selectedOptions[0].textContent;
    const selectedDem = $('input[name="dem_det"]:checked').val() == "dem" ? true : false;

    // Clear previous options
    $('p #port_optional').remove();
    $('p #service_optional').remove();
  
    // Append new options based on carrier
    switch (carrier) {
      case "WanHai":
        if (selectedDem){
          this.appendPortOptions(this.optionWanhai);
        } else {
          this.appendDefaultOptions();
        }
        break;
      case "JinJiang":
        this.appendPortOptions(this.optionJinJiang);
        break;
      case "HMM":
        this.appendPortOptions(this.optionHMM);
        break;
      case "Heunga":
        if (selectedDem){
          this.appendPortOptions(this.optionHeunga);
        } else {
          this.appendDefaultOptions();
        }
        break;
      case "Hapag":
        if (selectedDem){
          this.appendPortOptions(this.optionHapag);
        } else {
          this.appendDefaultOptions();
        }
        break;
      case "TSLine":
        this.appendPortOptions(this.optionTS);
        break;
      case "Cosco":
        this.appendServiceOptions(this.optionCosco);
        break;
      default:
        this.appendDefaultOptions();
        break;
    }
    this.toggleVisibility(carrier, selectedDem);
  }

  handleStartCount(event){
    $('[class="searchItemSelect start_countModal"]').css('display', 'none')
    const carrier_id = event.target.selectedOptions[0].value;
    const selectedDemDet = $('input[name="dem_det"]:checked').val();
    if (carrier_id.length > 0){
      $('#startCountField').css('display', 'block')
      $(`#start_countModal_${carrier_id}_${selectedDemDet}`).css("display","block")
    } else {
      $('#startCountField').css('display', 'none')
    }
  }
  
  appendPortOptions(options) {
    $('p #default_port_option').remove();
    $('p .port').append(options);
    if ($("#default_service_option").length < 1) {
      $('p .service').append(this.defaultServiceOption);
    }
  }
  
  appendServiceOptions(options) {
    $('p #default_service_option').remove();
    $('p .service').append(options);
    if ($("#default_port_option").length < 1) {
      $('p .port').append(this.defaultPortOption);
    }
  }
  
  appendDefaultOptions() {
    if ($("#default_port_option").length < 1) {
      $('p .port').append(this.defaultPortOption);
    }
    if ($("#default_service_option").length < 1) {
      $('p .service').append(this.defaultServiceOption);
    }
  }
  
  toggleVisibility(carrier, selectedDem) {
    const portCarriersInDem = ["HMM", "WanHai", "JinJiang", "Hapag", "TSLine", "Heunga"];
    const serviceCarriers = ["Cosco"];
    const portCarriersInDet = ["HMM", "JinJiang", 'TSLine'];
    const isPortVisibleInDem = portCarriersInDem.includes(carrier);
    const isPortVisibleInDet = portCarriersInDet.includes(carrier);
    const isServiceVisible = serviceCarriers.includes(carrier);
    $("#serviceSelect").css('display', isServiceVisible ? 'flex' : 'none');
    $('#outputItemFieldService').css("display", isServiceVisible ? 'flex' : 'none');
    if(selectedDem){
      $("#portSelect").css('display', isPortVisibleInDem ? 'flex' : 'none');
      $('#outputItemFieldPort').css("display", isPortVisibleInDem  ? 'flex' : 'none');
    } else {
      $("#portSelect").css('display', isPortVisibleInDet ? 'flex' : 'none');
      $('#outputItemFieldPort').css("display", isPortVisibleInDet  ? 'flex' : 'none');
    }
  }

  async computeDem() {
    let cntr_volume_set = {};
    cntr_volume_set[$('.cntr_size').val()] = [$('.container_volume').val()];
  
    // 'searchAppendItem' クラスの要素をループして追加
    $(`[class*="searchAppendItem"]:not(.gridBtn):not(.cntr_size)`).each(function() {
      let id = $(this).attr('id');
      let num = id.split('_')[1];
      let type = $(`#cntrSize_${num}`).val();
      let volume = $(`#containerVolume_${num}`).val();
      // 同じキーの場合は配列に追加
      if (!cntr_volume_set[type]) {
        cntr_volume_set[type] = [];
      }
      cntr_volume_set[type].push(volume);
    });
    try {
      var data = await $.ajax({
        type: 'GET',
        url: '/computings/search',
        data: {
          dem_det: $('input[name="dem_det"]:checked').val(),
          service: $('.service').val(),
          start: $('.start').val(),
          finish: $('.finish').val(),
          calc: $('.calc').val(),
          free: $('.free_time').val(),
          carrier: $('.carrier_name').val(),
          port: $('.port').val(),
          language: this.language,
          cntr_volume_set: cntr_volume_set
        },
        dataType: 'json'
      });
      console.log("通信完了", data.status);
      const date = new Date($('.start').val());
      let year = date.getFullYear();
      let month = date.getMonth() + 1;

      if (data.status !== "ok") {
        $('#calendar').empty();
        // エラーが発生した場合の処理
        $("#errorMsg").show().text(data.message);
        if (data.modal == "true"){
          // 強制ログインの場合の処理（Bootstrapモーダルを表示）
          var modal = new bootstrap.Modal($('#authModal'));
          modal.show();
        }
        this.update(year, month, { show: 1, build: "new" }, this.holidays);
        $('#modal-container').removeClass('active');
        this.clearInput();
        return;
      } else {
        // 正常時の処理
        $('#calendar').empty();
        this.updateUpperBreakDown();
        $("#errorMsg").hide().text("");
      }
  
      const months = [
        getYearMonth(date),
        getYearMonth(new Date($(".finish").val()))
      ];
  
      const config = {
        dem_det: data.dem_det,
        show: getMonthsDifference(months[0], months[1]),
        build: "update",
        start: data.start,
        finish: data.finish,
        carrier: data.carrier,
        service: data.service,
        port: data.port,
        freeDay: data.free_day + `${this.label_sets.day}`,
        startCount: data.start_count,
        calcMethod: data.calc_method,
        totalAmount: data.total_amount.toLocaleString(),
        events: data.calendar_events,
        summary: data.amount_summary
      };
  
      this.update(year, month, config, this.holidays);
    } catch (error) {
      // エラー処理
      console.error('Error in computeDem:', error);
      $("#errorMsg").show().text("通信エラーが発生しました。もう一度試してください。");
    }
  
    // 年月を取得する関数
    function getYearMonth(date) {
      const year = date.getFullYear();
      const month = (date.getMonth() + 1).toString().padStart(2, '0');
      return `${year}-${month}`;
    }
  
    // 月の差を計算する関数
    function getMonthsDifference(start, end) {
      const [startYear, startMonth] = start.split('-').map(Number);
      const [endYear, endMonth] = end.split('-').map(Number);
  
      const startTotalMonths = startYear * 12 + startMonth;
      const endTotalMonths = endYear * 12 + endMonth;
  
      if (startTotalMonths === endTotalMonths) {
        return 1;
      }
  
      return endTotalMonths - startTotalMonths + 1;
    }
  }

  hideHint(){
    $('#hintForDem').hide()
  }

  showHint(){
    $('#hintForDem').show()
  }

  update(year, month, config, holidays){
    const weeks = this.weeks;
    const calendarLabels = this.calendarLabels
    const label_sets = this.label_sets

    function showCalendar(year, month) {
      for (let i = 0; i < config.show; i++) {
        const calendarHtml = generateCalendar(year, month, holidays, calendarLabels, label_sets);
        const $sec = $(`<section class="slide ${i == 0 ? "current" : ""}" id="month_${i}"></section>`);
        $sec.html(calendarHtml);
        $('#calendar').append($sec);

        month++;
        if (month > 12) {
          year++;
          month = 1;
        }
      }
    }

    function generateCalendar(year, month, holidays, calendarLabels, label_sets) {
      const startDate = new Date(year, month - 1, 1); // 月の最初の日を取得
      const endDate = new Date(year, month, 0); // 月の最後の日を取得
      const endDayCount = endDate.getDate(); // 月の末日
      const lastMonthEndDate = new Date(year, month - 1, 0); // 前月の最後の日の情報
      const month_array = label_sets.month_array
      let lastMonthendDayCount = lastMonthEndDate.getDate(); // 前月の末日
      const startDay = startDate.getDay(); // 月の最初の日の曜日を取得
      let dayCount = 1; // 日にちのカウント
      let calendarHtml = ''; // HTMLを組み立てる変数
      let showArrow = config.show > 1 ? 'block' : 'none'

      calendarHtml += `<div class="calendarTitle">`
      calendarHtml += `<button id="prev" style="display:${showArrow};" class="leftArrow" type="button" data-action="click->home#caledarBehind">&lt;</button>`
      calendarHtml += `<h1 class="calndarMonth">${year}${month_array[month - 1]}</h1>`;
      calendarHtml += `<button id="next" style="display:${showArrow};" class="rightArrow" type="button" data-action="click->home#caledarAhead">&gt;</button>`
      calendarHtml += `</div>`
      calendarHtml += '<table class="calendar">';

      // 曜日の行を作成
      for (let i = 0; i < weeks.length; i++) {
        calendarHtml += `<td>${weeks[i]}</td>`;
      }

      for (let w = 0; w < 6; w++) {
        calendarHtml += '<tr>';
        for (let d = 0; d < 7; d++) {
          if (w == 0 && d < startDay) {            
            // 1行目で1日の曜日の前
            const num = lastMonthendDayCount - startDay + d + 1;
            calendarHtml += `<td class="is-disabled">${num}</td>`;
          } else if (dayCount > endDayCount) {
            // 末尾の日数を超えた
            const num = dayCount - endDayCount;
            calendarHtml += `<td class="is-disabled">${num}</td>`;
            dayCount++;
          } else {
            calendarHtml += setCalendarStyleHtml(config, year, month, dayCount, holidays, calendarLabels, label_sets)
            dayCount++;
          }
        }
        calendarHtml += '</tr>';
      }
      calendarHtml += '</table>';
      return calendarHtml;
    }
    function isHoliday(year, monthNum, dayCount, holidays) {
      var day = String(dayCount).padStart(2, "0");
      var month = String(monthNum).padStart(2, "0");
      var theDate = `${year}-${month}-${day}`

      return holidays.includes(theDate) ? true : false
    }

    function setCalendarStyleHtml(config, year, month, dayCount, holidays, calendarLabels, label_sets){
      let defaultStyle = isHoliday(year, month, dayCount, holidays) ? "calendar_td holiday" : "calendar_td"
      let theDataDate = `${year}-${('0' + month).slice(-2)}-${('0' + dayCount).slice(-2)}`;
      let defaultHTML = `<td class="${defaultStyle}" data-date="${theDataDate}">
      <div class="dayNum">
      ${dayCount}
      </div>
      ${isHoliday(year, month, dayCount, holidays) ? `<i class="fa fa-flag holiday_flag"></i>` : ''}
      `

      if (isHoliday(year, month, dayCount, holidays)){

      }
      if (config.build === "new" || config.events[theDataDate] == undefined) {
        return defaultHTML + "<p></p></td>";
      }
      let eventData = config.events[theDataDate].compute_elements.details
      let group = eventData[0].group
      let label = calendarLabels[group] || "";

      if (["freeStart", "freeBetween", "freeFinish"].includes(group)) {
        return `${defaultHTML}<div class="color ${group}"><span class="tooltip">${config.startCount}</span><span class="groupName">${label}</span></div></td>`;
      } else {
        let total_by_the_day = config.events[theDataDate].compute_total_by_the_day
        return `
          ${defaultHTML}
          <div data-action="mouseenter->home#handleTooltip" data-date="${theDataDate}" class="color ${group}">
            <span class="tooltip">${total_by_the_day.toLocaleString()}${label_sets.yen}</span>
            <span class="groupName">${label}</span>
          </div></td>`
      }
    }

    showCalendar(year, month);
    if (config.build == "update"){
      this.updateUpperBreakDown(config);
      this.updateLowerBreakDown(config)
      $('#modal-container').removeClass('active');
      let $ticketLeftOver = $('#TicketLeftOver');
      if ($ticketLeftOver.length > 0) {
        let beforeSearch = parseInt($ticketLeftOver.text(), 10);
        if (!isNaN(beforeSearch)) {
          $ticketLeftOver.text(beforeSearch - 1);
        }
      }
    }
  }

  updateUpperBreakDown(config='clear'){
    // 左上の明細細部を全て一度削除
    ["amountTariff_", "amountSmallTotal_", "amountVolumeNum_", "amountDateCount_", "amountCntrType_"].forEach(idPrefix => {
      $(`[id*="${idPrefix}"]`).text("");
    });

    if (config == 'clear'){
      $("#amountItemField_1").css("visibility", "hidden")
      $("#amountItemField_2").css("visibility", "hidden") 
      $("#amountItemField_3").css("visibility", "hidden") 
      $("#amountItemField_4").css("visibility", "hidden")
      $("[class*='amountItemBreakDownDetail_']").css("display", "none");
    } else {
      let index = 0;
      let smallTotals = [[], [], [], []]; // 各種小計をまとめる配列
      
      $.each(config.summary, function (key, val) {
        // 小計を計算して各配列に追加
        smallTotals[0].push(val.first_days * val.volume * val.first_tariff);
        smallTotals[1].push(val.second_days * val.volume * val.second_tariff);
        smallTotals[2].push(val.third_days * val.volume * val.third_tariff);
        smallTotals[3].push(val.fourth_days * val.volume * val.fourth_tariff);

        // 超過期間明細をループで設定
        for (let i = 1; i <= 4; i++) {
          let dateCount = val[`${ordinalToKey(i)}_days`]
          if (dateCount > 0) {
            $(`#amountDateCount_${i}_${index}`).text(dateCount);
            $(`#amountCntrType_${i}_${index}`).text(val.cntr_type)
            $(`#amountVolumeNum_${i}_${index}`).text(val.volume);
            $(`#amountTariff_${i}_${index}`).text(val[`${ordinalToKey(i)}_tariff`].toLocaleString());
            let smallTotalAmount = dateCount * val[`${ordinalToKey(i)}_tariff`] * val.volume
            $(`#amountSmallTotal_${i}_${index}`).text(smallTotalAmount.toLocaleString())

            $(`#amountDateCount_${i}_${index}, 
            #amountCntrType_${i}_${index},
            #amountVolumeNum_${i}_${index}, 
            #amountTariff_${i}_${index}, 
            #amountSmallTotal_${i}_${index}`).css('display', 'block');

            $(`.amountItemBreakDownDetail_${i}`).css("display", "block")
            $(`#amountItemField_${i}`).css("visibility", "visible");
          } else {
            $(`.amountItemBreakDownDetail_${i}`).css("display", "none")
            $(`#amountDateCount_${i}_${index}, 
            #amountCntrType_${i}_${index},
            #amountVolumeNum_${i}_${index}, 
            #amountTariff_${i}_${index}, 
            #amountSmallTotal_${i}_${index}`).css('display', 'none');
            $(`#amountItemField_${i}`).css("visibility", "hidden");
          }
        }

        if (index === 2) {
          return false; // ループを終了 (ビューが3つだけしか入らないため)
        }
        index++;
      });

      // 合計を計算して表示
      smallTotals.forEach((totals, i) => {
        let totalSum = totals.reduce((sum, current) => sum + current, 0);
        $(`#amountSmallTotalNum_${i + 1}`).text(totalSum.toLocaleString());
      });

      /**
       * 順序 (1, 2, 3, 4) を対応するキー名 (first, second, third, fourth) に変換する関数
       */
      function ordinalToKey(ordinal) {
        return ["first", "second", "third", "fourth"][ordinal - 1];
      }      
    }
    const selectedDemDet = $('input[name="dem_det"]:checked').val();
    $('#amountTotalName').text(selectedDemDet == "dem" ? this.dem_name : this.det_name)

    const isDemSelected = selectedDemDet === "dem";
    $('.amountSection')
      .toggleClass('amount_bk_dem', isDemSelected)
      .toggleClass('amount_bk_det', !isDemSelected);
    
    $('#amountTotalName')
      .toggleClass('amount_bk_dem', isDemSelected)
      .toggleClass('amount_bk_det', !isDemSelected);
    
    $('#open_modal')
      .toggleClass('startBtn_dem', isDemSelected)
      .toggleClass('startBtn_det', !isDemSelected);
    
    $('#amountTotalNum')
      .toggleClass('amount_font_dem', isDemSelected)
      .toggleClass('amount_font_det', !isDemSelected);
    
    $('.gridBtn')
    .toggleClass('startBtn_dem', isDemSelected)
    .toggleClass('startBtn_det', !isDemSelected);

    $('.cancelBtn')
    .toggleClass('startBtn_dem', isDemSelected)
    .toggleClass('startBtn_det', !isDemSelected);

    $('.startCalcBtn')
    .toggleClass('startBtn_dem', isDemSelected)
    .toggleClass('startBtn_det', !isDemSelected);

    $(`#de${isDemSelected ? "m" : "t"}Btn`).addClass(`is${isDemSelected ? "Dem" : "Det"}Selected`)
    $(`#de${isDemSelected ? "t" : "m"}Btn`).removeClass(`is${isDemSelected ? "Det" : "Dem"}Selected`)

    $("#amountTotalNum").text(config.totalAmount)
    $("[id='amountVolumeNum']").text(config.volume)
  }

  updateLowerBreakDown(config='clear'){
    $('#typeOutput_1, #typeOutput_2, #typeOutput_3').text('')
    $('#volumeOutput_1, #volumeOutput_2, #volumeOutput_3').text('')
    $('#freeDaysCalcMenthodOutput, #freeDaysOutput, #carrierOutput, #portOutput, #serviceOutput, #typeOutput, #startOutput, #finishOutput, #startCountOutput').text('');

    if(config != 'clear'){
      $('#carrierOutput').text(config.carrier)
      $('#portOutput').text(config.port)
      $('#serviceOutput').text(config.service)
      $('#startOutput').text(config.start)
      $('#finishOutput').text(config.finish)
      $('#freeDaysOutput').text(config.freeDay)
      $('#freeDaysCalcMenthodOutput').text(config.calcMethod)
      $('#startCountOutput').html(config.startCount)
      // 1つ目のオブジェクトを取得
      const firstSummary = Object.values(config.summary)[0];
      const secondSummary = Object.values(config.summary)[1];
      const thirdSummary = Object.values(config.summary)[2];

      if(firstSummary != undefined){
        const key = Object.keys(config.summary)[0];
        $('#typeOutput_1').text(key)
        $('#volumeOutput_1').text(firstSummary.volume)
      }
      if(secondSummary != undefined){
        const key = Object.keys(config.summary)[1];
        $('#typeOutput_2').text(key)
        $('#volumeOutput_2').text(secondSummary.volume)
      }
      if(thirdSummary != undefined){
        const key = Object.keys(config.summary)[2];
        $('#typeOutput_3').text(key)
        $('#volumeOutput_3').text(thirdSummary.volume)
      }
    }
  }

  clearInput(){
    $("#startDate, #finishDate, #carrierName, #cntrSize, #cntrType, #containerVolume").val(''); // modal入力欄
    $(`[class*="searchAppendItem"]`).remove(); // modal入力欄 追加したコンテナタイプと本数、削除ボタン
    $('#startCountField').css('display', 'none') // modal入力欄 起算方法の表示
    $("#carrierName").val($("#carrierName option:first").val()); // modal入力欄 船社名の選択肢
    $("#free_time").val($("#free_time option:first").val()); // modal入力欄 フリータイムの選択肢
    $("#start_cal").prop("disabled", true)
    $("#start_cal").css("cursor", "default")
     // カレンダー内部
    $('.freeStart, .freeBetween, .freeFinish, .firstStart, .firstBetween, .firstFinish, .secondStart, .secondBetween, .secondFinish, .thirdStart, .thirdBetween, .thirdFinish, .fourthStart, .fourthBetween, .fourthFinish').remove();

    $("#errorMsgField").text("")
    $("#amountTotalNum").text("0")
    this.updateLowerBreakDown()
    this.updateUpperBreakDown()
    this.setExceptionByCarrier("default")
  }

  closeModal(e){
    e.preventDefault()
    $('#modal-container').removeClass('active');
  }

  openModal(e){
    e.preventDefault()
    $('#modal-container').addClass('active');
  }

  addSearchItem(event){
    let selectedDet = $('input[name="dem_det"]:checked').val() == "det" ? true : false;
    const num = Math.max(...$("*[data-num]").map(function() {
      return Number($(this).data("num"));
    }).get());
    const newNum = num + 1
    event.currentTarget.setAttribute('data-num', newNum);
    const numOptions = Array.from({ length: 20 }, (_, i) => `<option value="${i + 1}">${i + 1}</option>`).join('');
    const selectedCntrType = $("#cntrType").val()

    const cntrOptions = this.containerOptions.map(option => `<option value="${option.value}" class="${option.class}" data-group="${option.group}">${option.text}</option>`).join("");
    const volume = `
      <select id="containerVolume_${newNum}" data-action="change->home#onChange" class="searchAppendItem container_volume grid-item searchAppend_${newNum}">
        <option selected="selected" value="">${this.pls_select}</option>
        ${numOptions}
      </select>
    `

    const cntrSize = `
      <select id="cntrSize_${newNum}" data-action="change->home#onChange" class="searchAppendItem cntr_size grid-item searchAppend_${newNum}">
        ${cntrOptions}
      </select>
    `;
    const minusBtn = `
      <button class="startBtn_${selectedDet ? 'det' : 'dem'} searchAppendItem gridBtn searchAppend_${newNum}" data-action="click->home#removeSearchItem" data-num="${newNum}">
        <i class="fa fa-minus-circle"></i>
        ${this.delete_btn}
      </button>
    `
    const addBtn = `
      <button class="startBtn_${selectedDet ? 'det' : 'dem'} searchAppendItem gridBtn searchAppend_${newNum}" data-action="click->home#addSearchItem" data-num="${newNum}">
        <i class="fa fa-plus-circle"></i>
        ${this.add_btn}
      </button>
    `
    $('#appendSearchField').append(cntrSize);
    $('#appendSearchField').append(volume);
    $('#appendSearchField').append(addBtn);
    $('#appendSearchField').append(minusBtn);
  }

  removeSearchItem(event) {
    let num = event.currentTarget.dataset.num;
    $(`[class*="searchAppend_${num}"]`).remove();
    this.onChange()
  }

  onChange(){
    let startDateSelected = $("#startDate").val().length > 0
    let finishDateSelected = $("#finishDate").val().length > 0
    let CarrierSelected = $("#carrierName").val().length > 0
    let CntrSelected = $("#cntrSize").val().length > 0
    let containerVolume = $("#containerVolume").val().length > 0
    let checkAppendItem = $(`[class*="searchAppendItem"]`).length > 0 ? false : true
    let isCMACGM = ($("#carrierName option:selected").text() == "CMACGM" )
    let selectedDet = $('input[name="dem_det"]:checked').val() == "det" ? true : false;
    let FreeTimeSelected = $("#free_time").val().length > 0

    // コンテナタイプの選択が、dry,rf,spごちゃ混ぜになっていないか確認
    let cntr_set = []
    let checkCntrType = false
    $(`[id*="cntrSize"] option:selected`).each(function() {
      if(isCMACGM && selectedDet && $(this).data("group") == "dryGroup"){
        let cntrSelected = $(this).text().slice(0, 4) + $(this).text().slice(-3); // 40FT HighCube DRY to 40FT DRY 
        cntr_set.push(cntrSelected);
      } else {
        cntr_set.push($(this).data("group")); 
      }
    });
    cntr_set = [...new Set(cntr_set)];
    checkCntrType = cntr_set.length == 1 ? true : false

    $(`[class*="searchAppendItem"]`).each(function() {
      if($(this).hasClass('gridBtn')){return true;}
      let id = $(this).attr('id')
      let num = id.split('_')[1];
      checkAppendItem = $(`#cntrSize_${num}`).val().length > 0 && $(`#containerVolume_${num}`).val().length > 0 ? true : false
    });

    let checkDate = false
    let numericStartDate = parseInt($("#startDate").val().replace(/-/g, ''), 10);
    let numericFinishDate = parseInt($("#finishDate").val().replace(/-/g, ''), 10);
    checkDate = numericStartDate < numericFinishDate ? true : false

    if (FreeTimeSelected && checkDate && checkCntrType && checkAppendItem && containerVolume && startDateSelected && finishDateSelected && CarrierSelected && CntrSelected){
      $("#start_cal").prop("disabled", false)
      $("#start_cal").css("cursor", "pointer")
      $("#errorMsgField").text("")
    } else {
      $("#start_cal").prop("disabled", true)
      $("#start_cal").css("cursor", "default")
      let msg = ""
      if (!checkCntrType) {
        msg += this.cntr_type_error;
        if (selectedDet && isCMACGM) {
          msg += this.det_cma_cntr_type_error;
        }
      }

      if (!checkDate && startDateSelected && finishDateSelected) {
        msg += this.date_error;
      }

      $("#errorMsgField").text(msg)
    }
  }

  handleTooltip(event){
    $(`[class="tooltip"]`).css("display", "none")
    $(event.currentTarget).find(".tooltip").css("display", "flex");
  }
}
