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

/* 公共部分 */
export interface Refer {
  sources: string[];
  license: string[];
}

/* 1. 实时天气 */
export interface Now {
  obsTime: string;
  temp: string;
  feelsLike: string;
  icon: string;
  text: string;
  wind360: string;
  windDir: string;
  windScale: string;
  windSpeed: string;
  humidity: string;
  precip: string;
  pressure: string;
  vis: string;
  cloud: string;
  dew: string;
}

export class NowWeatherModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  now: Now = {} as Now;
  refer: Refer = { sources: [], license: [] };
}

/* 2. 7 日天气 */
export interface Daily {
  fxDate: string;
  sunrise: string;
  sunset: string;
  moonrise: string;
  moonset: string;
  moonPhase: string;
  moonPhaseIcon: string;
  tempMax: string;
  tempMin: string;
  iconDay: string;
  textDay: string;
  iconNight: string;
  textNight: string;
  wind360Day: string;
  windDirDay: string;
  windScaleDay: string;
  windSpeedDay: string;
  wind360Night: string;
  windDirNight: string;
  windScaleNight: string;
  windSpeedNight: string;
  humidity: string;
  precip: string;
  pressure: string;
  vis: string;
  cloud: string;
  uvIndex: string;
}

export class Weather7dModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  daily: Daily[] = [];
  refer: Refer = { sources: [], license: [] };
}

/* 3. 24 小时天气 */
export interface Hourly {
  fxTime: string;
  temp: string;
  icon: string;
  text: string;
  wind360: string;
  windDir: string;
  windScale: string;
  windSpeed: string;
  humidity: string;
  pop: string;
  precip: string;
  pressure: string;
  cloud: string;
  dew: string;
}

export class Weather24hModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  hourly: Hourly[] = [];
  refer: Refer = { sources: [], license: [] };
}

/* 4. 实时空气质量 */
export interface AirNow {
  pubTime: string;
  aqi: string;
  level: string;
  category: string;
  primary: string;
  pm10: string;
  pm2p5: string;
  no2: string;
  so2: string;
  co: string;
  o3: string;
}

export interface Station {
  pubTime: string;
  name: string;
  id: string;
  aqi: string;
  level: string;
  category: string;
  primary: string;
  pm10: string;
  pm2p5: string;
  no2: string;
  so2: string;
  co: string;
  o3: string;
}

export class NowAirModel {
  code: string = '';
  updateTime: string = '';
  fxLink: string = '';
  now: AirNow = {} as AirNow;
  station: Station[] = [];
  refer: Refer = { sources: [], license: [] };
}