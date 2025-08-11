// 预算表
export interface BudgetModel{
  id: number;
  category: string; // 分类
  amount: number;   // 预算金额
  cycle: number;    // 周期(月/周)
}