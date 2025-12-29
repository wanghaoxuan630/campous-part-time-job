import router from '@ohos.router';

@Entry
@Component
struct MainPage {
  @State currentIndex: number = 0;

  build() {
    Column() {
      // 页面内容区域（欢迎语或 logo）
      Stack() {
        Text('欢迎使用校园兼职系统')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .align(Alignment.Center)
      }
      .layoutWeight(1)

      // 底部导航栏
      Row() {
        this.NavButton('兼职', 'pages/JobListPage')
        this.NavButton('报名记录', 'pages/MyApplicationsPage')
        this.NavButton('简历', 'pages/ResumePage')
        this.NavButton('我的', 'pages/ProfilePage')
      }
      .height(60)
      .backgroundColor('#F0F0F0')
    }
  }

  @Builder
  NavButton(title: string, targetUrl: string) {
    Column() {
      Text(title)
        .fontSize(16)
        .fontColor(Color.Black)
    }
    .width('25%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      router.pushUrl({ url: targetUrl });
    })
  }
}
