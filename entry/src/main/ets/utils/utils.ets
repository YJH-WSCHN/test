export interface Utils {
  getDate: () => string;
  getDay: () => string;
  getDayArr: () => string[];
  getHoursArr: () => string[];
}
/* 全局只计算一次日期数据 */
const weeks: string[] = ['周日', '周一', '周二', '周三', '周四', '周五', '周六'];
const myDate: Date = new Date();
const mon: number = myDate.getMonth() + 1;
const date: number = myDate.getDate();
const hours: number = myDate.getHours();
const day: number = myDate.getDay();

/* 获取日期，格式：xx月xx日 */
const getDate = (): string => `${mon}月${date}日`;

/* 获取星期几 */
const getDay = (): string => weeks[day];

/* 获取今日往后五天 */
const getDayArr = (): string[] => {
  const arr: string[] = [
    '今天',
    '明天',
    weeks[day <= 4 ? day + 2 : day - 5],
    weeks[day <= 3 ? day + 3 : day - 4],
    weeks[day <= 2 ? day + 4 : day - 3]
  ];
  return arr;
};

/* 获取此刻往后五小时 */
const getHoursArr = (): string[] => {
  const hoursArr: string[] = [];
  for (let i = 0; i < 5; i++) {
    hoursArr.push(`${hours + i}:00`);
  }
  return hoursArr;
};

/* utils 导出 */
const utils:Utils = {
  getDate,
  getDay,
  getDayArr,
  getHoursArr
};

export default utils;