// 账户表
export interface AccountModel {
  id: number; // 主键
  name: string; // 账户名称
  type: number; // 账户类型 0 日常开支 1 投资理财 2 负债明细
  balance: number; // 当前余额
  createTime: number; // 创建时间戳
}