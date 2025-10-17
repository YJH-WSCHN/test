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
// 1. 先声明接口
export interface Now {
  obsTime;
  temp;
  feelsLike;
  icon;
  text;
  wind360;
  windDir;
  windScale;
  windSpeed;
  humidity;
  precip;
  pressure;
  vis;
  cloud;
  dew;
}

export interface Refer {
  sources: string[];
  license: string[];
}

// 实时天气数据模型
export class NowWeatherModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  now: Now = {} as Now;   // 空对象先断言，后面填充
  refer: Refer = { sources: [], license: [] };
}


//7日天气天气数据模型
export interface Daily {
  fxDate;
  sunrise;
  sunset;
  moonrise;
  moonset;
  moonPhase;
  moonPhaseIcon;
  tempMax;
  tempMin;
  iconDay;
  textDay;
  iconNight;
  textNight;
  wind360Day;
  windDirDay;
  windScaleDay;
  windSpeedDay;
  wind360Night;
  windDirNight;
  windScaleNight;
  windSpeedNight;
  humidity;
  precip;
  pressure;
  vis;
  cloud;
  uvIndex;
}

export class Weather7dModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  daily: Daily[] = [];          // ✅ 显式数组类型
  refer: Refer = { sources: [], license: [] };
}

//24小时天气预报
export interface Hourly {
  fxTime;
  temp;
  icon;
  text;
  wind360;
  windDir;
  windScale;
  windSpeed;
  humidity;
  pop;
  precip;
  pressure;
  cloud;er
  dew;
}

export class Weather24hModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  hourly: Hourly[] = [];
  refer: Refer = { sources: [], license: [] };
}