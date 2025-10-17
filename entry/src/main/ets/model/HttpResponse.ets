import http from '@ohos.net.http';
export type HttpHeader = Record<string, string>;
export class HttpResponse<T extends Object = Object> {
  result: string | Object | ArrayBuffer | T = '';
  resultType: http.HttpDataType = http.HttpDataType.STRING;
  responseCode: http.ResponseCode | number = 0;
  header: HttpHeader = {};
  cookies: string = '';
}