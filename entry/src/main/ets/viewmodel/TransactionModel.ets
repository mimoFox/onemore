
// 交易记录表
export interface TransactionModel{
  id: number;       // 主键
  accountId: number; // 外键-账户ID
  type: number;     // 收支类型 0 支出 1 收入
  amount: number;   // 金额
  category: string; // 分类
  imgName?:string
  remark?: string;  // 备注(可选)
  createTime: string; // 创建时间戳
}