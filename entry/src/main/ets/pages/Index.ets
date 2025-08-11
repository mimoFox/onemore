import { TabsItemModel } from '../viewmodel/TabsItemModel';
import { promptAction } from '@kit.ArkUI';
import HomePage from '../components/HomePage';
import AccountPage from '../components/AccountPage';
import BillPage from '../components/BillPage';
import MinePage from '../components/MinePage';

@Entry
@Component
struct Index {
  // 导航栏数据
  @State tabsItemList: TabsItemModel[] = [
    {
      text: '首页',
      normalImg: '',
      activeImg: $r('app.media.ic_house')
    },
    {
      text: '账单',
      normalImg: '',
      activeImg: $r('app.media.ic_analysis')
    },
    {
      text: '发现',
      normalImg: '',
      activeImg: $r('app.media.ic_send')
    },
    {
      text: '我的',
      normalImg: '',
      activeImg: $r('app.media.ic_mine')
    }
  ]
  @State curIndex: number = 0

  @Builder
  tabBuilder(item: TabsItemModel, index: number) {
    Column({ space: 3 }) {
      Image(item.activeImg)
        .width(28).aspectRatio(1)
        .fillColor(this.curIndex === index ? '#f60' : '#333')
      Text(item.text).fontSize(14).fontColor(this.curIndex === index ? '#f60' : '#333')
    }
  }

  // @State currentBreakpoint: string = 'md';

  build() {
    // GridRow({ breakpoints: { value: ['600vp', '700vp', '800vp', '900vp', '1000vp'] } }) {
    //   GridCol({
    //     span: {
    //       xs: 12,
    //       sm: 12,
    //       md: 12,
    //       lg: 12,
    //       xl: 12,
    //       xxl: 12
    //     }
    //   }) {
    //     Row() {
    //       Text(this.currentBreakpoint)
    //         .fontSize(100)
    //         .fontWeight(FontWeight.Bolder)
    //     }
    //     .width('100%')
    //     .height('100%')
    //     .alignItems(VerticalAlign.Center)
    //     .justifyContent(FlexAlign.Center)
    //   }
    // }
    // .onBreakpointChange((breakPoint: string) => {
    //   this.currentBreakpoint = breakPoint;
    // })

    Tabs({ barPosition: BarPosition.End, index: $$this.curIndex }) {
      ForEach(this.tabsItemList, (item: TabsItemModel, index: number) => {
        TabContent() {
          Column() {
            if (index === 0) {
              HomePage()
            } else if (index === 1) {
              BillPage()
            } else if (index === 2) {
              BillPage()
            } else if (index === 3) {
              MinePage()
            }
          }
          .width('100%')
          .backgroundColor('#ffeceaea')
          .padding({ left: 10, right: 10 })
        }
        .tabBar(this.tabBuilder(item, index))
      })
    }
    .width('100%')

  }
}