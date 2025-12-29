export interface LoginData {
  token: string;
  studentId: number;   // 数据库自增 ID
  studentNo: string;   // ⭐ 新增：真正的学号
}

export interface ApiResponse<T> {
  code: number;
  msg: string;
  data: T;
}

export interface JobDetailParams {
  id: string;
}
