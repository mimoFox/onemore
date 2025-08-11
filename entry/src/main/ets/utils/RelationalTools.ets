import relationalStore from '@ohos.data.relationalStore';
import { AccountModel } from '../viewmodel/AccountModel';

const STORE_CONFIG:relationalStore.StoreConfig = {
  name: 'FinanceDB.db',
  securityLevel: relationalStore.SecurityLevel.S1
};

let rdbStore:relationalStore.RdbStore;
relationalStore.getRdbStore(getContext(), STORE_CONFIG, (err, store) => {
  if (err) {
    console.error(`Failed to get RdbStore. Code:${err.code},message:${err.message}`);
    return;
  }
  rdbStore = store;
  // 建表
  const sql = `CREATE TABLE IF NOT EXISTS account (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type INTEGER,
        balance REAL,
        createTime INTEGER)`;
  rdbStore.executeSql(sql);
});

// 插入账户数据
async function insertAccount(account: AccountModel) {
  const valueBucket:relationalStore.ValuesBucket = {
    'name': account.name,
    'type': account.type,
    'balance': account.balance,
    'createTime': new Date().getTime()
  };
  try {
    await rdbStore.insert('account', valueBucket);
    console.info('Succeeded in inserting account.');
  } catch (err) {
    console.error(`Failed to insert account. Code:${err.code},message:${err.message}`);
  }
}

//复杂查询示例（按月份统计收支）
async function queryMonthlySummary(year: number, month: number) {
  const startTime = new Date(year, month-1, 1).getTime();
  const endTime = new Date(year, month, 1).getTime();

  const predicates = new relationalStore.RdbPredicates('transaction');
  predicates.between('createTime', startTime, endTime);

  try {
    const result = await rdbStore.query(
      predicates,
      ['type', 'SUM(amount) as total']
    );
    while (result.goToNextRow()) {
      const type = result.getDouble(result.getColumnIndex('type'));
      const total = result.getDouble(result.getColumnIndex('total'));
      console.info(`Type:${type}, Total:${total}`);
    }
    result.close();
  } catch (err) {
    console.error(`Failed to query. Code:${err.code},message:${err.message}`);
  }
}