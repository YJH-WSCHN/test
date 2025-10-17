/*
 * Copyright (c) 2023 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import { BusinessError } from '@ohos.base';
import SideBar from './view/SideBar'
import SideBarContent from './view/SideBarContent'
import SideBarContentBac from './view/SideBarContentBac'
import { CityModel } from '../model/CityModel'
import { WeatherUiModel } from '../model/WeatherUiModel'
import utils from '../utils/utils'
import {getNowWeather, get7dWeather, get24hWeather} from '../network/api/WeatherApi'
import {NowWeatherModel, Weather7dModel, Weather24hModel} from '../model/NowWeatherModel'
import { data } from '@kit.TelephonyKit';

@Entry
@Component
struct Index {
  @State isShowSideBar: boolean = false;
  @State @Watch('initData') selectCity: CityModel = { locationId: 101280601, locationName: '深圳' };
  @State weatherUiModel: WeatherUiModel = {
    nowTemp: 0,
    nowWeatherText: 0,
    tempMax: 0,
    tempMin: 0,
    category: 0,
    precip: 0,
    hourlyTemp: [],
    iconDays: [],
    date: '-月-日',
    day: '',
    dayArr:[],
    hoursArr: [],
  };

  // 绘制界面
  @Builder
  contentArea() {
    if (this.isShowSideBar) {
      SideBarContentBac({ isShowSideBar: this.isShowSideBar })
    } else {
      SideBarContent({
        isShowSideBar: this.isShowSideBar,
        selectCity: this.selectCity,
        weatherUiModel: this.weatherUiModel
      })
        .onClick(()=>{
          this.initData()
        })
    }
  }

  build() {
    SideBarContainer(SideBarContainerType.Embed) {
      SideBar({ selectCity: this.selectCity, isShowSideBar: this.isShowSideBar })
      this.contentArea()
    }
    .showControlButton(false)
    .showSideBar(this.isShowSideBar)
    .autoHide(false)
    .sideBarWidth(160)
    .width('100%')
  }
  //生命周期接口
  aboutToAppear(): void {
    this.initData()
  }
  async initData(){
    let resultNow = await getNowWeather(this.selectCity.locationId)
    let weatherNow = resultNow.result as NowWeatherModel
    this.weatherUiModel.nowTemp = weatherNow.now.temp
    this.weatherUiModel.precip = weatherNow.now.precip
    this.weatherUiModel.nowWeatherText = weatherNow.now.text
    this.weatherUiModel.category = weatherNow.now.windDir
    this.weatherUiModel.nowTemp = weatherNow.now.temp
    //获取24小时天气信息
    this.weatherUiModel.hoursArr = utils.getHoursArr()
    let result24h = await get24hWeather(this.selectCity.locationId)
    let weather24h = result24h.result as Weather24hModel
    this.weatherUiModel.hourlyTemp = []
    for(let index = 0;index<5;index++){
      this.weatherUiModel.hourlyTemp.push({ temp: weather24h.hourly[index].temp })
    }
    //最近7日信息
    this.weatherUiModel.dayArr =  utils.getDayArr()
    let result7d = await get7dWeather(this.selectCity.locationId)
    let weather7d = result7d.result as Weather7dModel
    this.weatherUiModel.tempMax = weather7d.daily[0].tempMax
    this.weatherUiModel.tempMin = weather7d.daily[0].tempMin
    this.weatherUiModel.iconDays = []
    for(let index = 0;index<5;index++){
      this.weatherUiModel.iconDays.push({iconDay: weather7d.daily[index].iconDay + '.png'})
    }
    //日期信息
    this.weatherUiModel.date = utils.getDate()
    this.weatherUiModel.day = utils.getDay()

  }


}
