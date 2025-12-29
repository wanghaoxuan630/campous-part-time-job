import http from '@ohos.net.http';
import { ApiResponse } from '../common/types';

export class Http {
  static baseUrl: string = 'http://192.168.43.29:8080'; // ← 你的真实 IP

  static async get<T>(url: string, token?: string): Promise<ApiResponse<T>> {
    const httpRequest = http.createHttp();
    try {
      const response = await httpRequest.request(
        this.baseUrl + url,
        {
          method: http.RequestMethod.GET,
          header: {
            'Content-Type': 'application/json',
            'token': token ?? ''
          }
        }
      );

      const resultString =
        typeof response.result === 'string'
          ? response.result
          : String.fromCharCode(
          ...new Uint8Array(response.result as ArrayBuffer)
        );

      return JSON.parse(resultString) as ApiResponse<T>;
    } catch (e) {
      console.error('GET 请求失败：', JSON.stringify(e));
      return { code: -1, msg: '网络异常', data: null } as ApiResponse<T>;
    } finally {
      httpRequest.destroy();
    }
  }

  static async post<T>(url: string, data: object, token?: string): Promise<ApiResponse<T>> {
    const httpRequest = http.createHttp();
    try {
      const response = await httpRequest.request(
        this.baseUrl + url,
        {
          method: http.RequestMethod.POST,
          header: {
            'Content-Type': 'application/json',
            'token': token ?? ''
          },
          extraData: JSON.stringify(data)
        }
      );

      const resultString =
        typeof response.result === 'string'
          ? response.result
          : String.fromCharCode(
          ...new Uint8Array(response.result as ArrayBuffer)
        );

      return JSON.parse(resultString) as ApiResponse<T>;
    } catch (e) {
      console.error('POST 请求失败：', JSON.stringify(e));
      return { code: -1, msg: '网络异常', data: null } as ApiResponse<T>;
    } finally {
      httpRequest.destroy();
    }
  }
}
