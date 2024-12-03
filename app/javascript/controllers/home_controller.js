import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr";
import { Japanese } from "flatpickr/dist/l10n/ja";
import holiday_jp from '@holiday-jp/holiday_jp';

export default class extends Controller {
  static targets = ["finish", "start"]

  initialize() {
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

    const weeks = ['日', '月', '火', '水', '木', '金', '土']
    this.weeks = weeks

    const valueMapping = {
      0: dryValueArr,
      1: reeferValueArr,
      2: openTopValueArr,
      3: flatRackValueArr
    };
    this.valueMapping = valueMapping

    const containerOptions = [
      { value: "", text: "選択してください", class: "typeSelectOption", visible: false },
      { value: "1", text: "20FT DRY",class: "typeSelectOption", visible: false },
      { value: "2", text: "40FT DRY", class: "typeSelectOption", visible: false },
      { value: "3", text: "40FT HighCube DRY", class: "typeSelectOption", visible: false },
      { value: "4", text: "20FT Reefer", class: "typeSelectOption", visible: false },
      { value: "5", text: "40FT HighCube Reefer", class: "typeSelectOption", visible: false },
      { value: "6", text: "20FT OpenTop", class: "typeSelectOption", visible: false },
      { value: "7", text: "40FT OpenTop", class: "typeSelectOption", visible: false },
      { value: "8", text: "20FT FlatRack", class: "typeSelectOption", visible: false },
      { value: "9", text: "40FT FlatRack", class: "typeSelectOption", visible: false }
    ];
    this.containerOptions = containerOptions

    const calendarLabels = {
      freeStart: "フリータイム",
      firstStart: "超過期間&#x2460;",
      secondStart: "超過期間&#x2461;",
      thirdStart: "超過期間&#x2462;",
      fourthStart: "超過期間&#x2463;"
    };
    this.calendarLabels = calendarLabels

    const defaultPortOption = `<option id="default_port_option">ALL</option>`;
    const optionWanhai = `
      <option id="port_optional" value="Tokyo&Osaka">東京港か大阪港</option>
      <option id="port_optional" value="Except Tokyo&Osaka">東京港と大阪港以外</option>
    `;
    const optionJinJiang = `
      <option id="port_optional" value="Naha">那覇</option>
      <option id="port_optional" value="Except Naha">那覇以外</option>
    `;
    const optionCosco = `
      <option id="service_optional" value="Japan China Service">日中航路</option>
      <option id="service_optional" value="Except Japan China Service">日中航路以外</option>
    `;
    const defaultServiceOption = `<option id="default_service_option">ALL</option>`;
    this.defaultPortOption = defaultPortOption
    this.optionWanhai = optionWanhai
    this.optionJinJiang = optionJinJiang
    this.optionCosco = optionCosco
    this.defaultServiceOption = defaultServiceOption
  }

  connect(){
    var holidays = this.holidays

    $(".typeSelectOption").each(function(index) {
      $(this).wrap('<span class="option-hide" id="option-hide-' + (index+1) + '"></span>');
    });

    flatpickr(this.startTarget,{
      locale: Japanese,
      onChange: (selectedDates, dateStr, instance)=>{
        triggerFinishDatepicker(this.finishTarget, selectedDates)
      },
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      },
      onReady: function (selectedDates, dateStr, instance) {
        addHtml(instance, "起算日")
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      },
      onMonthChange: function (selectedDates, dateStr, instance) {
        addHtml(instance, "起算日")
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      }
    });

    flatpickr(this.finishTarget,{
      locale: Japanese,
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      },
      onReady: function (selectedDates, dateStr, instance) {
        addHtml(instance, "Pick日")
        $(".flatpickr-month").addClass("addStyleFlatPicker")
      },
      onMonthChange: function (selectedDates, dateStr, instance) {
        addHtml(instance, "Pick日")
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
        locale: Japanese, // locale for this instance only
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
  
    // Clear previous options
    $('p #port_optional').remove();
    $('p #service_optional').remove();
  
    // Append new options based on carrier
    switch (carrier) {
      case "WanHai":
        this.appendPortOptions(this.optionWanhai);
        break;
      case "JinJiang":
        this.appendPortOptions(this.optionJinJiang);
        break;
      case "Cosco":
        this.appendServiceOptions(this.optionCosco);
        break;
      default:
        this.appendDefaultOptions();
        break;
    }
  
    // Handle visibility and display of port and service fields
    this.toggleVisibility(carrier);
  
    // Adjust container size options for YangMing
    // Temporary ignore
    // this.adjustContainerSize(carrier);
  }

  handleStartCount(event){
    $('[class="start_countModal"]').css('display', 'none')
    const carrier_id = event.target.selectedOptions[0].value;
    $(`#start_countModal_${carrier_id}`).css("display","block")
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
  
  toggleVisibility(carrier) {
    const isPortVisible = carrier === "WanHai" || carrier === "JinJiang";
    const isServiceVisible = carrier === "Cosco";
  
    $("#portSelect").css('visibility', isPortVisible ? 'visible' : 'hidden');
    $("#serviceSelect").css('visibility', isServiceVisible ? 'visible' : 'hidden');
    $('#outputItemFieldPort').css("display", isPortVisible ? 'flex' : 'none');
    $('#outputItemFieldService').css("display", isServiceVisible ? 'flex' : 'none');
  }
  
  
  // adjustContainerSize(carrier) {
  //   if (carrier === "YangMing") {
  //     $('p .cntr_size option[value=6]').text("20FT OpenTop（Ingage）");
  //     $('p .cntr_size option[value=7]').text("40FT OpenTop（Ingage）");
  //     $('p .cntr_size option[value=8]').text("20FT FlatRack（Ingage）");
  //     $('p .cntr_size option[value=9]').text("40FT FlatRack（Ingage）");
  //   } else {
  //     $('p .cntr_size option[value=6]').text("20FT OpenTop");
  //     $('p .cntr_size option[value=7]').text("40FT OpenTop");
  //     $('p .cntr_size option[value=8]').text("20FT FlatRack");
  //     $('p .cntr_size option[value=9]').text("40FT FlatRack");
  //   }
  // }
  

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
          service: $('.service').val(),
          start: $('.start').val(),
          finish: $('.finish').val(),
          calc: $('.calc').val(),
          free: $('.free_time').val(),
          carrier: $('.carrier_name').val(),
          port: $('.port').val(),
          cntr_volume_set: cntr_volume_set
        },
        dataType: 'json'
      });
  
      const date = new Date($('.start').val());
      let year = date.getFullYear();
      let month = date.getMonth() + 1;
  
      if (data.status !== "ok") {
        // エラーが発生した場合の処理
        $('#calendar').empty();
        this.update(year, month, { show: 1, build: "new" }, this.holidays);
        $("#errorMsg").show().text(data.message);
        $('#modal-container').removeClass('active');
        this.clearInput();
        return;
      } else {
        // 正常時の処理
        $('#calendar').empty();
        this.updateBreakDown();
        $("#errorMsg").hide().text("");
      }
  
      const months = [
        getYearMonth(date),
        getYearMonth(new Date($(".finish").val()))
      ];
  
      const config = {
        show: getMonthsDifference(months[0], months[1]),
        build: "update",
        start: data.start,
        finish: data.finish,
        carrier: data.carrier,
        service: data.service,
        port: data.port,
        startCount: data.start_count,
        totalAmount: data.total_amount,
        events: data.calendar_events,
        summary: data.amount_summary
      };
  
      this.update(year, month, config, this.holidays);
    } catch (error) {
      // エラー処理
      console.log()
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
  

  update(year, month, config, holidays){
    const weeks = this.weeks;
    const calendarLabels = this.calendarLabels
    function showCalendar(year, month) {
      for (let i = 0; i < config.show; i++) {
        const calendarHtml = generateCalendar(year, month, holidays, calendarLabels);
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

    function generateCalendar(year, month, holidays, calendarLabels) {
      const startDate = new Date(year, month - 1, 1); // 月の最初の日を取得
      const endDate = new Date(year, month, 0); // 月の最後の日を取得
      const endDayCount = endDate.getDate(); // 月の末日
      const lastMonthEndDate = new Date(year, month - 1, 0); // 前月の最後の日の情報
      let lastMonthendDayCount = lastMonthEndDate.getDate(); // 前月の末日
      const startDay = startDate.getDay(); // 月の最初の日の曜日を取得
      let dayCount = 1; // 日にちのカウント
      let calendarHtml = ''; // HTMLを組み立てる変数
      let showArrow = config.show > 1 ? 'block' : 'none'

      calendarHtml += `<div class="calendarTitle">`
      calendarHtml += `<button id="prev" style="display:${showArrow};" class="leftArrow" type="button" data-action="click->home#caledarBehind">&lt;</button>`
      calendarHtml += `<h1 class="calndarMonth">${year}年${month}月</h1>`;
      calendarHtml += `<button id="next" style="display:${showArrow};" class="rightArrow" type="button" data-action="click->home#caledarAhead">&gt;</button>`
      calendarHtml += `<input type="submit" name="commit" value="入力画面表示" id="open_modal" class="startBtn" data-action="click->home#openModal" data-disable-with="入力画面表示">`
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
            calendarHtml += setCalendarStyleHtml(config, year, month, dayCount, holidays, calendarLabels)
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

    function setCalendarStyleHtml(config, year, month, dayCount, holidays, calendarLabels){
      let defaultStyle = isHoliday(year, month, dayCount, holidays) ? "calendar_td holiday" : "calendar_td"
      let theDataDate = `${year}-${('0' + month).slice(-2)}-${('0' + dayCount).slice(-2)}`;
      let defaultHTML = `<td class="${defaultStyle}" data-date="${theDataDate}"><div class="dayNum">${dayCount}</div>`
      if (config.build === "new" || config.events[theDataDate] == undefined) {
        return defaultHTML + "<p></p></td>";
      }
      let eventData = config.events[theDataDate].compute_elements.details
      let group = eventData[0].group
      let label = calendarLabels[group] || "";

      if (["freeStart", "freeBetween", "freeFinish"].includes(group)) {
        return `${defaultHTML}<div class="color ${group}">${label}</div></td>`;
      } else {
        let total_by_the_day = config.events[theDataDate].compute_total_by_the_day

        return `${defaultHTML}<div data-action="mouseenter->home#handleTooltip" data-date="${theDataDate}" class="color ${group}"><span class="tooltip">${total_by_the_day}円</span>${label}</div></td>`
      }
    }

    showCalendar(year, month);
    if (config.build == "update"){
      this.updateBreakDown(config);
      this.updateOutput(config)
      $('#modal-container').removeClass('active');
    }
  }

  updateBreakDown(config='clear'){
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
      
        // 各種データをループで設定
        for (let i = 1; i <= 4; i++) {
          let dateCount = val[`${ordinalToKey(i)}_days`]

          if (dateCount > 0) {
            $(`#amountDateCount_${i}_${index}`).text(dateCount);
            $(`#amountVolumeNum_${i}_${index}`).text(val.volume);
            $(`#amountTariff_${i}_${index}`).text(val[`${ordinalToKey(i)}_tariff`]);
            let smallTotalAmount = dateCount * val[`${ordinalToKey(i)}_tariff`] * val.volume
            $(`#amountSmallTotal_${i}_${index}`).text(smallTotalAmount)

            $(`#amountDateCount_${i}_${index}, 
            #amountVolumeNum_${i}_${index}, 
            #amountTariff_${i}_${index}, 
            #amountSmallTotal_${i}_${index}`).css('display', 'block');
         

            $(`.amountItemBreakDownDetail_${i}`).css("display", "flex")
            $(`#amountItemField_${i}`).css("visibility", "visible");
          } else {
            $(`.amountItemBreakDownDetail_${i}`).css("display", "none")
            $(`#amountDateCount_${i}_${index}, 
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
        $(`#amountSmallTotalNum_${i + 1}`).text(totalSum);
      });

      /**
       * 順序 (1, 2, 3, 4) を対応するキー名 (first, second, third, fourth) に変換する関数
       */
      function ordinalToKey(ordinal) {
        return ["first", "second", "third", "fourth"][ordinal - 1];
      }      
    }

    $("#amountTotalNum").text(config.totalAmount)
    $("[id='amountVolumeNum']").text(config.volume)
  }

  updateOutput(config='clear'){
    $("#type_volumeOutput").remove()
    if(config == 'clear'){
      $('#typeOutput, #volumeOutput, #carrierOutput, #portOutput, #serviceOutput, #typeOutput, #startOutput, #finishOutput, #startCountOutput').text('');
      $("#type_volumeOutput").remove();
    } else {
      let type_volume = ""
      $.each(config.summary, function (key, val) {
        type_volume += `<div class="outputItemResult" id="type_volumeOutput">${key}: ${val.volume}</p>`
      })
      $('#carrierOutput').text(config.carrier)
      $('#portOutput').text(config.port)
      $('#serviceOutput').text(config.service)
      $('#startOutput').text(config.start)
      $('#finishOutput').text(config.finish)
      $('#startCountOutput').text(config.startCount)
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

      // $('#typeOutput').text(config.)
      // $('#volumeOutput').text(config.startCount)
    }
  }

  clearInput(){
    $("#startDate, #finishDate, #carrierName, #cntrSize, #cntrType, #containerVolume").val('');
    $(`[class*="searchAppendItem"]`).remove();
    $("#start_cal").prop("disabled", true)
    $("#start_cal").css("cursor", "default")
    this.updateOutput()
    this.updateBreakDown()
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
    const num = Number(event.currentTarget.dataset.num);
    const newNum = num + 1
    event.currentTarget.setAttribute('data-num', newNum);
    const numOptions = Array.from({ length: 20 }, (_, i) => `<option value="${i + 1}">${i + 1}</option>`).join('');
    const selectedCntrType = $("#cntrType").val()
    let visibility = false
    if(selectedCntrType.length > 0){
      visibility = this.valueMapping[selectedCntrType]
    }

    if (visibility) {
      visibility.forEach(val => {
        const option = this.containerOptions.find(opt => opt.value === String(val));
        if (option) option.visible = true;
      });
    }
    
    const cntrOptions = this.containerOptions.map(option => `<option value="${option.value}" class="${option.class}" style="display:${option.visible ? "block" : "none"};">${option.text}</option>`).join("");
    const volume = `
      <select id="containerVolume_${newNum}" data-action="change->home#onChange" class="searchAppendItem container_volume grid-item searchAppend_${newNum}"">
        <option selected="selected" value="">選択してください</option>
        ${numOptions}
      </select>
    `

    const cntrSize = `
      <select id="cntrSize_${newNum}" data-action="change->home#onChange" class="searchAppendItem cntr_size grid-item searchAppend_${newNum}"">
        ${cntrOptions}
      </select>
    `;
    const minusBtn = `
      <button class="searchAppendItem grid-item gridBtn" style="padding:10px;" data-action="click->home#removeSearchItem" data-num="${newNum}">
        <i class="fa fa-minus-circle"></i>
        削除
      </button>
    `

    $('#appendSearchField').append(volume);
    $('#appendSearchField').append(cntrSize);
    $('#appendSearchField').append(minusBtn);
  }

  removeSearchItem(event) {
    let num = event.currentTarget.dataset.num;
    $(`[class*="searchAppend_${num}"]`).remove();
    $(event.currentTarget).remove();
  }

  handleTypeSelect(event){
    const selected = event.currentTarget.value
    
    if(selected.length < 1){
      this.updateOptionDisplay([])
    } else {
      const valueArray = this.valueMapping[selected] || [];
      this.updateOptionDisplay(valueArray)
    }
  }

  updateOptionDisplay(valueArray) {
    $(`[class*="typeSelectOption"]`).each(function() {
      $(this).prop("selected", false);
      let value = $(this).val();
      let changeTo = valueArray.length === 0 || !valueArray.includes(Number(value)) ? "close" : "open";

      if (changeTo == "open"){
        $(`#option-hide-${value}`).contents().unwrap()
      } else if ($(`#option-hide-${value}`).length === 0 && changeTo == "close"){
        $(this).wrap(`<span class="option-hide" id="option-hide-${value}"></span>`);
      }
    });
  }

  onChange(){
    let startDateSelected = $("#startDate").val().length > 0
    let finishDateSelected = $("#finishDate").val().length > 0
    let CarrierSelected = $("#carrierName").val().length > 0
    let CntrSelected = $("#cntrSize").val().length > 0
    let containerVolume = $("#containerVolume").val().length > 0
    let checkAppendItem = $(`[class*="searchAppendItem"]`).length > 0 ? false : true

    $(`[class*="searchAppendItem"]`).each(function() {
      if($(this).hasClass('gridBtn')){return true;}
      let id = $(this).attr('id')
      let num = id.split('_')[1];
      checkAppendItem = $(`#cntrSize_${num}`).val().length > 0 && $(`#containerVolume_${num}`).val().length > 0 ? true : false
    });

    if (checkAppendItem && containerVolume && startDateSelected && finishDateSelected && CarrierSelected && CntrSelected){
      let numericStartDate = parseInt($("#startDate").val().replace(/-/g, ''), 10);
      let numericFinishDate = parseInt($("#finishDate").val().replace(/-/g, ''), 10);
      if (numericStartDate < numericFinishDate) {
        $("#start_cal").prop("disabled", false)
        $("#start_cal").css("cursor", "pointer")
      }
    } else {
      $("#start_cal").prop("disabled", true)
      $("#start_cal").css("cursor", "default")
    }
  }

  handleTooltip(event){
    $(`[class="tooltip"]`).css("display", "none")
    $(event.currentTarget).find(".tooltip").css("display", "flex");
  }
}
