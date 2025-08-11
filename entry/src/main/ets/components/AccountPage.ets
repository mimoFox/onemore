import { formatDate, formatTimestamp } from "../utils/DateTimeTools"
import { AccountModel } from "../viewmodel/AccountModel"

@Builder
export function AccountPage_Builder() {
  AccountPage()
}

@Component
export default struct AccountPage {
  pathStack: NavPathStack = new NavPathStack()
  @State accountList: AccountModel[] = []
  @State isShowAddSheet: boolean = false
  @State balance: number = 0
  @State selectedDate: Date = new Date()
  @State isShowDate: boolean = false
  @State createTime: number = this.selectedDate.getTime(); // 创建时间戳
  @State accountName: string = ''
  @State type: number = 0

  addAccount() {
    const tempAccount: AccountModel = {
      id: 1314,
      name: this.accountName,
      type: this.type,
      balance: this.balance,
      createTime: this.createTime
    }

    this.accountList.push(tempAccount)
    this.balance = 0
  }

  // 添加数据的UI界面
  @Builder
  AddSheetBuilder() {
    Column() {
      Row() {
        Text('金额：').fontSize(20).fontWeight(600)
        TextInput({ placeholder: '请输入金额', text: $$this.balance })
          .fontSize(20)
      }
      .margin({ left: 10 })

      Row() {
        Text('账本名称：').fontSize(20).fontWeight(600)
        TextInput({ placeholder: '请输入账本名称', text: $$this.accountName })
          .fontSize(20)
      }
      .margin({ left: 10 })

      Row() {
        Text('类别：').fontSize(20).fontWeight(600)
        Select([{ value: '日常开支' }, { value: '投资理财' }, { value: '负债记录' }])
          .selected(this.type)
          .onSelect((index: number, value: string) => {
            this.type = index
          })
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

      Button('add').onClick(() => {
        this.addAccount()
        this.isShowAddSheet = false
      })

    }
    .padding(20)
    .width('100%')
    .height('100%')
    .alignItems(HorizontalAlign.Start)
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Bottom }) {
        List() {
          ForEach(this.accountList, (account: AccountModel, index: number) => {
            ListItem() {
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
                    Row() {
                      Text('余额').fontSize(20).fontColor('#fff')
                      Text(account.name).fontSize(16).fontColor('#fff')
                    }
                    .width('100%')
                    .justifyContent(FlexAlign.SpaceBetween)

                    Text(account.balance + '元').fontSize(30).fontWeight(600).fontColor('#fff')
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
                    Text(formatTimestamp(account.createTime)).fontSize(16).fontColor('#fff')
                    // Text('肯德基').fontSize(18).fontColor('#fff')
                  }

                  Text(account.type === 0 ? '日常开支' : account.type === 1 ? '投资理财' : '负债记录')
                    .fontSize(18)
                    .fontColor('#fff')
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
            }
          })
        }
        .width('100%')
        .height('100%')
        .scrollBar(BarState.Off)

        Row() {
          Button('新建账本')
            .width(150)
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
      .height('100%')
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })


  }
}