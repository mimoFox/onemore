import { TransactionModel } from "../viewmodel/TransactionModel"
import { promptAction } from "@kit.ArkUI"
import { util } from "@kit.ArkTS";
import { CategoryModel } from "../viewmodel/TabsItemModel";
import { AccountModel } from "../viewmodel/AccountModel";
import { formatDate, formatTimestamp } from "../utils/DateTimeTools";

// import TimeDateDialog, { DialogDateController } from "./TimeDateDialog";

@Component
export default struct HomePage {
  pageInfos: NavPathStack = new NavPathStack()
  @State isShowAddSheet: boolean = false
  @State isShowDate: boolean = false
  @State uid: number = Number(util.generateRandomUUID()); // 主键
  @State accountId: number = 1314; // 外键-账户ID
  @State billList: TransactionModel[] = [
    {
      id: 111111,
      accountId: this.accountId,
      type: 0,
      category: '购物',
      amount: 98,
      imgName: 'ic_cart',
      remark: '买了一条裙子',
      createTime: formatTimestamp(new Date().getTime())
    },
    {
      id: 111112,
      accountId: this.accountId,
      type: 0,
      category: '旅行',
      amount: 78,
      imgName: 'ic_travel',
      remark: '去云南旅游',
      createTime: formatTimestamp(new Date().getTime())
    }
  ]
  @State type: number = 0; // 收支类型
  @State amount: number = 0; // 金额
  @State category: string = '餐饮'; // 分类
  @State imgName: string = '' // 分类icon
  @State remark?: string = ''; // 备注(可选)
  @State selectedDate: Date = new Date()
  @State createTime: number = this.selectedDate.getTime(); // 创建时间戳
  // 支出列表
  @State expendituresList: CategoryModel[] = [
    {
      icon: $r('app.media.ic_catering'),
      text: '餐饮',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_cart'),
      text: '购物',
      name: 'ic_cart',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_daily'),
      text: '日用',
      name: 'ic_daily',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_catering'),
      text: '蔬菜',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_traffic'),
      text: '交通',
      name: 'ic_traffic',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_travel'),
      text: '旅行',
      name: 'ic_travel',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_pet'),
      text: '宠物',
      name: 'ic_pet',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_clothes'),
      text: '服装',
      name: 'ic_clothes',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_digital'),
      text: '数码',
      name: 'ic_digital',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_tobacco'),
      text: '烟酒',
      name: 'ic_tobacco',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_snacks'),
      text: '零食',
      name: 'ic_snacks',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_medical'),
      text: '医疗',
      name: 'ic_medical',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_house'),
      text: '住房',
      name: 'ic_house',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_car'),
      text: '汽车',
      name: 'ic_car',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_kids'),
      text: '儿童',
      name: 'ic_kids',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_gift'),
      text: '礼物',
      name: 'ic_gift',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_donation'),
      text: '捐赠',
      name: 'ic_donation',
      isSelect: false
    }
  ]
  // 收入列表
  @State revenueList: CategoryModel[] = [
    {
      icon: $r('app.media.ic_catering'),
      text: '工资',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_catering'),
      text: '理财',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_catering'),
      text: '兼职',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_catering'),
      text: '礼金',
      name: 'ic_catering',
      isSelect: false
    },
    {
      icon: $r('app.media.ic_catering'),
      text: '其他',
      name: 'ic_catering',
      isSelect: false
    },
  ]
  @State curIndex: number = 0
  @State accountList: AccountModel[] = []

  // @State DateDialogRef: DialogDateController = new DialogDateController(); //用于调用子组件的方法 唤醒弹窗

  addAmount() {
    const amount: TransactionModel = {
      id: this.uid,
      accountId: this.accountId,
      type: 0,
      category: this.category,
      imgName: this.imgName,
      amount: this.amount,
      remark: this.remark,
      createTime: formatTimestamp(this.createTime)
    }
    this.billList.push(amount)
    this.amount = 0
    this.remark = ''
  }

  // 添加数据的UI界面
  @Builder
  AddSheetBuilder() {
    Column() {
      Tabs() {
        TabContent() {
          Column({ space: 15 }) {
            GridRow({
              columns: {
                xs: 1,
                sm: 4,
                md: 6,
                lg: 8
              },
              gutter: 10
            }) {
              ForEach(this.expendituresList, (expenditures: CategoryModel, index: number) => {
                GridCol() {
                  Stack() {
                    if (expenditures.isSelect) {
                      Text()
                        .width(60)
                        .height(60)
                        .borderRadius(30)
                        .backgroundColor('#ff0')
                    }

                    Column() {
                      Image(expenditures.icon).width(35).aspectRatio(1)
                      Text(expenditures.text).fontSize(20)
                    }
                    .onClick(() => {
                      if (this.curIndex >= 0) {
                        this.expendituresList[this.curIndex].isSelect = false
                      }

                      // this.expendituresList[index].isSelect = !this.expendituresList[index].isSelect
                      this.expendituresList[index].isSelect = true
                      this.curIndex = index
                      this.expendituresList = this.expendituresList.map(item => item)

                      if (expenditures.isSelect) {
                        this.category = expenditures.text
                        this.imgName = expenditures.name
                      }
                    })
                  }
                }

              })

            }

            Row() {
              Text('金额：').fontSize(20).fontWeight(600)
              TextInput({ placeholder: '请输入金额', text: $$this.amount })
                .fontSize(20)
            }
            .margin({ left: 10 })

            Row() {
              Text('类别：').fontSize(20).fontWeight(600)
              Text(this.category).fontSize(20).fontWeight(600)
            }
            .margin({ left: 10 })

            Row({ space: 10 }) {
              Text('日期： ').fontSize(20).fontWeight(600)
              Text(formatDate(this.selectedDate))
                .fontSize(20)
                .onClick(() => {
                  this.isShowDate = !this.isShowDate
                })
            }
            .margin({ left: 10 })

            if (this.isShowDate) {
              DatePicker({
                start: new Date('1970-1-1'),
                end: new Date('2100-1-1'),
                selected: this.selectedDate
              })
                .disappearTextStyle({ color: Color.Gray, font: { size: '16fp', weight: FontWeight.Bold } })
                .textStyle({ color: '#ff182431', font: { size: '18fp', weight: FontWeight.Normal } })
                .selectedTextStyle({
                  color: '#ff0000FF',
                  font: {
                    size: '26fp',
                    weight: FontWeight.Regular,
                    family: "HarmonyOS Sans",
                    style: FontStyle.Normal
                  }
                })
                .onDateChange((value: Date) => {
                  this.selectedDate = value
                  this.createTime = value.getTime()
                  console.info('select current date is: ' + value.toString())
                })
            }

            Row() {
              Text('备注：').fontSize(20).fontWeight(600)
              TextInput({ placeholder: '备注', text: $$this.remark })
                .fontSize(20)
                .layoutWeight(1)
                .borderRadius(0)
            }
            .width('100%')
            .margin({ left: 10 })

            Button('添加')
              .type(ButtonType.Normal)
              .width('80%')
              .height(50)
              .alignSelf(ItemAlign.Center)
              .onClick(() => {
                this.addAmount()
                this.isShowAddSheet = false
              })

          }
          .padding(20)
          .width('100%')
          .height('100%')
          .alignItems(HorizontalAlign.Start)

        }
        .tabBar('支出')
        .onClick(() => {
          this.isShowDate = false
        })

        TabContent() {

        }.tabBar('收入')
      }
      .animationDuration(300)

    }
    .width('100%')
  }

  @Builder
  deleteBtn(index: number) {
    Column() {
      Button('删除')
        .type(ButtonType.Normal)
        .width('100%')
        .height('100%')
        .backgroundColor('#f00')
        .fontSize(20)
        .onClick(() => {
          this.billList.splice(index, 1)
        })
    }
    .width(80).height(60)
  }

  build() {
    Navigation(this.pageInfos) {
      Column() {

        // 头部展示区
        Column() {
          Row() {
            Stack() {
              Column() {
              }.width('100%').height('100%').borderRadius(30).backgroundColor('#ff6151fa')

              Progress({ value: 10, total: 100, type: ProgressType.Ring })
                .width(80).height(80).color('#FF6')
                .style({ strokeWidth: 15, scaleCount: 15, scaleWidth: 5 })
            }
            .width(100)
            .height(100)

            Column({ space: 5 }) {
              Text('余额').fontSize(20).fontColor('#fff')
              Text('2000.87 元').fontSize(30).fontWeight(600).fontColor('#fff')
            }
            .layoutWeight(1)
            .height(100)
            .padding({ left: 15 })
            .alignItems(HorizontalAlign.Start)
            .justifyContent(FlexAlign.Center)

          }
          .width('100%')
          .padding(10)

          Row() {
            Row({ space: 10 }) {
              Image($r('app.media.ic_part_time')).width(30).fillColor('#fff')
              Text('9月30日').fontSize(18).fontColor('#fff')
              Text('肯德基').fontSize(18).fontColor('#fff')
            }

            Text('-89元').fontSize(18).fontColor('#fff')
          }
          .width('95%')
          .justifyContent(FlexAlign.SpaceBetween)
          .backgroundColor('#ff6151fa')
          .borderRadius(50)
          .padding(10)
        }
        .radialGradient({
          //坐标
          center: [0, 220],
          //半径
          radius: 400,
          //重复
          repeating: false,
          //颜色
          colors: [[0x5D65EA, 0.0], [0x5D65EA, 0.6], [0x9C64FE, 1]] // 数组末尾元素占比小于1时满足重复着色效果
        })
        .borderRadius(20)
        .margin({ top: 15 })
        .padding(10)

        // 消费明细列表

        Stack({ alignContent: Alignment.Bottom }) {
          List({ space: 10 }) {
            ForEach(this.billList, (amount: TransactionModel, index: number) => {
              ListItem() {
                Row() {
                  Column() {
                    Row() {
                      Row({ space: 10 }) {
                        Image($r(`app.media.${amount.imgName}`)).width(30).aspectRatio(1)
                        Text(amount.category).fontSize(22).fontWeight(500)
                          .fontColor('#ff02b763')
                      }
                      .height('100%')

                      Column({ space: 5 }) {
                        Text(amount.type === 0 ? `支出: ${amount.amount}元` : `收入: ${amount.amount}元`)
                          .fontSize(18).fontWeight(500)
                        Text(amount.createTime + "").fontSize(16).fontColor('#ffb8b8b8')
                      }
                      .height('100%')
                      .alignItems(HorizontalAlign.End)

                    }
                    .width('100%')
                    .justifyContent(FlexAlign.SpaceBetween)
                    .backgroundColor('#FFF')
                    .padding(10)
                    .borderRadius({ topLeft: 10, topRight: 10 })
                    .height(60)

                    if (amount.remark) {
                      Row() {
                        Text('备注：' + amount.remark)
                          .fontSize(14)
                          .maxLines(2)
                          .textOverflow({ overflow: TextOverflow.Ellipsis })
                          .fontColor('#ffc3c1c1')
                      }
                      .width('100%')
                      .justifyContent(FlexAlign.Start)
                      .padding(10)
                      .backgroundColor('#FFF')
                      .borderRadius({ bottomLeft: 10, bottomRight: 10 })
                    }
                  }

                }
              }
              .swipeAction({
                end: this.deleteBtn(index)
              })
              .onClick(() => {
                this.pageInfos.pushPath({ name: 'AccountPage' })
              })
            })
          }
          .width('100%')
          .height('100%')
          .scrollBar(BarState.Off)

          Row() {
            Button('记一笔')
              .width(100)
              .height(50)
              .fontSize(20)
              .fontWeight(600)
              .type(ButtonType.Normal)
              .borderRadius(10)
              .backgroundColor('#F60')
              .onClick(() => {
                this.isShowAddSheet = !this.isShowAddSheet
              })
              .bindSheet($$this.isShowAddSheet, this.AddSheetBuilder())
          }
          .width('100%')
          .height(80)
          .justifyContent(FlexAlign.Center)
          .backgroundColor(Color.Transparent)
        }
        .width('100%')
        .layoutWeight(1)
        .margin({ top: 15 })

      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Start)
    }
    .width('100%')
    .height('100%')

  }
}