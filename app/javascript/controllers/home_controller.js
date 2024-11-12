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
  }

  connect(){
    var holidays = this.holidays

    flatpickr(this.startTarget,{
      locale: Japanese,
      onChange: (selectedDates, dateStr, instance)=>{
        triggerFinishDatepicker(this.finishTarget, selectedDates)
      },
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      }
    });

    flatpickr(this.finishTarget,{
      locale: Japanese,
      onDayCreate: function(dObj, dStr, fp, dayElem){
        addColor(dayElem)
      }
    });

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
    var default_port_option =  `<option id="default_port_option">ALL</option>`
    var option_wanhai = `<option id="port_optional" value="Tokyo&Osaka">東京港か大阪港</option><option id="port_optional" value="Except Tokyo&Osaka">東京港と大阪港以外</option>`
    var option_jin_jiang = `<option id="port_optional" value="Naha">那覇</option><option id="port_optional" value="Except Naha">那覇以外</option>`

    var default_service_option =  `<option id="default_service_option">ALL</option>`
    var option_cosco = `<option id="service_optional" value="Japan China Service">日中航路</option><option id="service_optional" value="Except Japan China Service">日中航路以外</option>`
    var carrier = event == "default" ? event : event.target.selectedOptions[0].textContent;

    $('p #port_optional').remove()
    $('p #service_optional').remove()
    switch (carrier) {
      case "WanHai":
        $('p #default_port_option').remove()
        $('p .port').append(option_wanhai)
        if($("#default_service_option").length < 1){
          $('p .service').append(default_service_option)
        }
        $("#portSelect").css('visibility', 'visible')
        $("#serviceSelect").css('visibility', 'hidden')
        $('#outputItemFieldPort').css("display", 'flex')
        $('#outputItemFieldService').css("display", 'none')
        break;
      case "JinJiang":
        $('p #default_port_option').remove()
        $('p .port').append(option_jin_jiang)
        if($("#default_service_option").length < 1){
          $('p .service').append(default_service_option)
        }
        $("#portSelect").css('visibility', 'visible')
        $("#serviceSelect").css('visibility', 'hidden')
        $('#outputItemFieldPort').css("display", 'flex')
        $('#outputItemFieldService').css("display", 'none')
        break;
      case "Cosco":
        $('p #default_service_option').remove()
        $('p .service').append(option_cosco)
        if($("#default_port_option").length < 1){
          $('p .port').append(default_port_option)
        }
        $("#serviceSelect").css('visibility', 'visible')
        $("#portSelect").css('visibility', 'hidden')
        $('#outputItemFieldPort').css("display", 'none')
        $('#outputItemFieldService').css("display", 'flex')
        break
      default:
        if($("#default_port_option").length < 1){
          $('p .port').append(default_port_option)
        }
        if($("#default_service_option").length < 1){
          $('p .service').append(default_service_option)
        }
        $("#portSelect").css('visibility', 'hidden')
        $("#serviceSelect").css('visibility', 'hidden')
        $('#outputItemFieldPort').css("display", 'none')
        $('#outputItemFieldService').css("display", 'none')
        break
    }


    if (carrier == "YangMing") {
      $('p .cntr_size option[value=6]').text("20FT OpenTop（Ingage）")
      $('p .cntr_size option[value=7]').text("40FT OpenTop（Ingage）")
      $('p .cntr_size option[value=8]').text("20FT FlatRack（Ingage）")
      $('p .cntr_size option[value=9]').text("40FT FlatRack（Ingage）")
    } else {
      $('p .cntr_size option[value=6]').text("20FT OpenTop")
      $('p .cntr_size option[value=7]').text("40FT OpenTop")
      $('p .cntr_size option[value=8]').text("20FT FlatRack")
      $('p .cntr_size option[value=9]').text("40FT FlatRack")
    }
  }

  async computeDem(){
    let cntr_volume_set = {}
    cntr_volume_set[$('.cntr_size').val()] = [$('.container_volume').val()];
    $(`[class*="searchAppendItem"]:not(.gridBtn):not(.cntr_size)`).each(function() {
      // container_volumeだけをループ
      let id = $(this).attr('id');
      let num = id.split('_')[1];
      let type = $(`#cntrSize_${num}`).val();
      let volume = $(`#containerVolume_${num}`).val()

      // 同じキーの場合は配列に追加
      if (!cntr_volume_set[type]) {
        cntr_volume_set[type] = [];
      }

      cntr_volume_set[type].push(volume);
    });

    var Service = $('.service')
    var Start = $('.start');
    var Finish = $('.finish');
    var Calc = $('.calc')
    var Free = $('.free_time')
    var Carrier = $('.carrier_name')
    var Port = $('.port')

    var data = await $.ajax({
      type: 'GET',
      url: '/computings/search',
      data: {
        service: Service.val(),
        start: Start.val(),
        finish: Finish.val(),
        calc: Calc.val(),
        free: Free.val(),
        carrier: Carrier.val(),
        port: Port.val(),
        cntr_volume_set: cntr_volume_set
      },
      dataType: 'json'
    });

    const date = new Date(Start.val())
    let year = date.getFullYear();
    let month = date.getMonth() + 1;

    if (!data.job){
      $('#calendar').empty();
      this.update(year, month, {show: 1, build: "new"}, this.holidays)
      $("#errorMsg").css('display','block')
      $("#errorMsg").text(data.message)
      $('#modal-container').removeClass('active');
      this.clearInput()
      return
    } else {
      $('#calendar').empty();
      this.updateBreakDown()
      $("#errorMsg").text("")
      $("#errorMsg").css('display','none')
    }

    const months = [getYearMonth(date), getYearMonth(new Date(Finish.val()))];
    const config = {
      // 起算日の月とpick日の月までの間の月の数
      show: getMonthsDifference(months[0], months[1]),
      build: "update",
      start: data.start,
      finish: data.finish,
      carrier: data.carrier,
      service: data.service,
      type: data.type,
      port: data.port,
      volume: data.volume,
      startCount: data.start_count,
      freeStart: data.free_period[0],
      freeFinish: data.free_period[1],
      firstRangeStart: data.first_each_day[0][0],
      firstRangeFinish: data.first_each_day[0].slice(-1)[0],
      secondRangeStart: data.second_each_day[0][0],
      secondRangeFinish: data.second_each_day[0].slice(-1)[0],
      thirdRangeStart: data.third_each_day[0][0],
      thirdRangeFinish: data.third_each_day[0].slice(-1)[0],
      fourthRangeStart: data.fourth_each_day[0][0],
      fourthRangeFinish: data.fourth_each_day[0].slice(-1)[0],
      firstDateCount: data.first_each_day[1], 
      secondDateCount: data.second_each_day[1], 
      thirdDateCount: data.third_each_day[1],
      fourthDateCount: data.fourth_each_day[1], 
      firstAmount: data.first_amount,
      secondAmount:data.second_amount,
      thirdAmount: data.third_amount,
      fourthAmount: data.fourth_amount,
      firstTariff: data.first_tariff,
      secondTariff: data.second_tariff,
      thirdTariff: data.third_tariff,
      fourthTariff: data.fourth_tariff,
      firstDisplay: data.first_display,
      secondDisplay: data.second_display,
      thirdDisplay: data.third_display,
      fourthDisplay: data.fourth_display,
      totalAmount: data.total_amount
    };

    function getYearMonth(date) {
      const year = date.getFullYear();
      const month = (date.getMonth() + 1).toString().padStart(2, '0'); // 月は0から始まるので +1
      return `${year}-${month}`;
    }

    function getMonthsDifference(start, end) {
      const [startYear, startMonth] = start.split('-').map(Number); // 'YYYY-MM'を分割して数値に変換
      const [endYear, endMonth] = end.split('-').map(Number);
    
      // 年と月を使って総月数を計算
      const startTotalMonths = startYear * 12 + startMonth; // 開始年月の総月数
      const endTotalMonths = endYear * 12 + endMonth; // 終了年月の総月数
    
      // 開始月と終了月が同じなら差は 0 にする
      if (startTotalMonths === endTotalMonths) {
        return 1;
      }
    
      // 月数の差を求め、終了月も含めるために +1
      return endTotalMonths - startTotalMonths + 1;
    }
    this.update(year, month, config, this.holidays);
  }

  update(year, month, config, holidays){
    const weeks = ['日', '月', '火', '水', '木', '金', '土'];
    function showCalendar(year, month) {
      for (let i = 0; i < config.show; i++) {
        const calendarHtml = generateCalendar(year, month, holidays);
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

    function generateCalendar(year, month, holidays) {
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
      calendarHtml += `</div>`
      calendarHtml += '<table>';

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
            calendarHtml += setCalendarStyle(config, year, month, dayCount, holidays)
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

    function setCalendarStyle(config, year, month, dayCount, holidays){
      let defaultStyle = isHoliday(year, month, dayCount, holidays) ? "calendar_td holiday" : "calendar_td"
      let theDataDate = `${year}-${month}-${dayCount}`
      let defaultHTML = `<td class="${defaultStyle}" data-date="${theDataDate}"><div class="dayNum">${dayCount}</div>`
      if (config.build == "new"){
        return defaultHTML + "<p></p></td>";
      }

      var theDate = Number(`${year}${String(month).padStart(2, '0')}${String(dayCount).padStart(2, '0')}`)
      var freeStart = Number(config.freeStart.replace(/-/g, ''))
      var freeFinish = Number(config.freeFinish.replace(/-/g, ''))
      var firstStart = Number((config.firstRangeStart || '0').replace(/-/g, ''))
      var firstFinish = Number((config.firstRangeFinish || '0').replace(/-/g, ''))
      var secondStart = Number((config.secondRangeStart || '0').replace(/-/g, ''))
      var secondFinish = Number((config.secondRangeFinish || '0').replace(/-/g, ''))
      var thirdStart = Number((config.thirdRangeStart || '0').replace(/-/g, ''))
      var thirdFinish = Number((config.thirdRangeFinish || '0').replace(/-/g, ''))
      var fourthStart = Number((config.fourthRangeStart || '0').replace(/-/g, ''))
      var fourthFinish = Number((config.fourthRangeFinish || '0').replace(/-/g, ''))

      if (theDate == freeStart){
        return defaultHTML + `<p class="freeStart">フリータイム</p></td>` + "</td>";
      } else if(theDate == freeFinish) {
        return defaultHTML + `<p class="freeFinish"></p></td>` + "</td>";
      } else if (theDate > freeStart && theDate < freeFinish)  {
        return defaultHTML + `<p class="freeBetween"></p></td>` + "</td>";
      } else if (theDate == firstStart) {
        return defaultHTML + `<p class="firstStart">超過期間&#x2460;</p></td>` + "</td>";
      } else if (theDate == firstFinish) {
        return defaultHTML + `<p class="firstFinish"></p></td>` + "</td>";
      } else if (theDate > firstStart && theDate < firstFinish) {
        return defaultHTML + `<p class="firstBetween"></p></td>` + "</td>";
      } else if (theDate == secondStart) {
        return defaultHTML + `<p class="secondStart">超過期間&#x2461;</p></td>` + "</td>";
      } else if (theDate == secondFinish) {
        return defaultHTML + `<p class="secondFinish"></p></td>` + "</td>";
      } else if (theDate > secondStart && theDate < secondFinish) {
        return defaultHTML + `<p class="secondBetween"></p></td>` + "</td>";
      } else if (theDate == thirdStart) {
        return defaultHTML + `<p class="thirdStart">超過期間&#x2462;</p></td>` + "</td>";
      } else if (theDate == thirdFinish) {
        return defaultHTML + `<p class="thirdFinish"></p></td>` + "</td>";
      } else if (theDate > thirdStart && theDate < thirdFinish) {
        return defaultHTML + `<p class="thirdBetween"></p></td>` + "</td>";
      } else if (theDate == fourthStart) {
        return defaultHTML + `<p class="fourthStart">超過期間&#x2463;</p></td>` + "</td>";
      } else if (theDate == fourthFinish) {
        return defaultHTML + `<p class="fourthFinish"></p></td>` + "</td>";
      } else if (theDate > fourthStart && theDate < fourthFinish) {
        return defaultHTML + `<p class="fourthBetween"></p></td>` + "</td>";
      } else {
        return defaultHTML + "<p></p></td>";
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
      $("#amountTotalNum").text('0')
      $("#amountVolumeNum").text('0')
    }

    if (config.firstDisplay){
      $("#amountItemField_1").css("visibility", "visible") 
      $("#amountDateCount_1").text(config.firstDateCount)
      $("#amountSmallTotalNum_1").text(config.firstAmount)
      $("#amountTariff_1").text(config.firstTariff)
    }

    if (config.secondDisplay){
      $("#amountItemField_2").css("visibility", "visible") 
      $("#amountDateCount_2").text(config.secondDateCount)
      $("#amountSmallTotalNum_2").text(config.secondAmount)
      $("#amountTariff_2").text(config.secondTariff)
    }
    if (config.thirdDisplay){
      $("#amountItemField_3").css("visibility", "visible")
      $("#amountDateCount_3").text(config.thirdDateCount)
      $("#amountSmallTotalNum_3").text(config.thirdAmount)
      $("#amountTariff_3").text(config.thirdTariff)
    }
    if (config.fourthDisplay){
      $("#amountItemField_4").css("visibility", "visible")
      $("#amountDateCount_4").text(config.fourthDateCount)      
      $("#amountSmallTotalNum_4").text(config.fourthAmount)
      $("#amountTariff_4").text(config.fourthTariff)
    }
    $("#amountTotalNum").text(config.totalAmount)
    $("[id='amountVolumeNum']").text(config.volume)
  }

  updateOutput(config='clear'){
    if(config == 'clear'){
      $('#carrierOutput').text("")
      $('#portOutput').text("")
      $('#serviceOutput').text("")
      $('#typeOutput').text("")
      $('#startOutput').text("")
      $('#finishOutput').text("")
      $('#numOutput').text("")
      $('#startCountOutput').text("")
    } else {
      $('#carrierOutput').text(config.carrier)
      $('#portOutput').text(config.port)
      $('#serviceOutput').text(config.service)
      $('#typeOutput').text(config.type)
      $('#startOutput').text(config.start)
      $('#finishOutput').text(config.finish)
      $('#numOutput').text(`${config.volume}本`)
      $('#startCountOutput').text(config.startCount)
    }
  }

  clearInput(){
    $("#startDate").val("")
    $("#finishDate").val("")
    $("#carrierName").val("")
    $("#cntrSize").val("")
    $("#containerVolume").val("")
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
      // valueArray が空の場合すべて "none"、それ以外は条件に応じて切り替え
      let changeTo = valueArray.length === 0 || !valueArray.includes(Number(value)) ? "none" : "block";
      $(this).css("display", changeTo);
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
}
