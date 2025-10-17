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

/** 小时温度对象 */
export interface HourlyTempItem {
  temp: string;
}

/** 每日图标对象 */
export interface IconDayItem {
  iconDay: string;
}

/** 天气首页模型 */
export class WeatherUiModel {
  nowTemp = 0;
  nowWeatherText = 0;
  tempMax = 0;
  tempMin = 0;
  category = 0;
  precip = 0;
  hourlyTemp: HourlyTempItem[] = [];
  iconDays: IconDayItem[] = [];
  date: string = '';
  day: string = '';
  dayArr: string[] = [];
  hoursArr: string[] = [];
}