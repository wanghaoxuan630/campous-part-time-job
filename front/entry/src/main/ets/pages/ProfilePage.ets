import { Store } from '../common/store';
import promptAction from '@ohos.promptAction';

@Entry
@Component
export struct ProfilePage {
  build() {
    Column() {
      Text('个人中心')
        .fontSize(26)
        .margin({ bottom: 20 })

      // ⭐ 显示真正的学号
      Text(`学号：${Store.studentNo}`)
        .fontSize(18)
        .margin({ top: 10 })

      // Token（调试用）
      Text(`Token：${Store.token}`)
        .fontSize(14)
        .fontColor(Color.Gray)
        .margin({ top: 10 })

      Divider().margin({ top: 20, bottom: 20 })

      // 退出登录
      Button('退出登录')
        .backgroundColor('#E53935')
        .fontColor(Color.White)
        .margin({ top: 20 })
        .onClick(() => {
          Store.token = '';
          Store.studentId = 0;
          Store.studentNo = ''; // ⭐ 清空学号
          promptAction.showToast({ message: '已退出登录' });
        })

      Text('更多功能开发中...')
        .fontSize(16)
        .fontColor(Color.Gray)
        .margin({ top: 30 })
    }
    .padding(20)
  }
}
