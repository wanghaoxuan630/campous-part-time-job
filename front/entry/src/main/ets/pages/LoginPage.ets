import router from '@ohos.router';
import { Http } from '../utils/http';
import { Store } from '../common/store';
import { LoginData } from '../common/types';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct LoginPage {
  @State username: string = '';
  @State password: string = '';
  @State loading: boolean = false;

  build() {
    Column() {
      Text('校园兼职系统登录')
        .fontSize(24)
        .margin({ bottom: 20 })

      TextInput({ placeholder: '账号', text: this.username })
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.username = val)

      TextInput({ placeholder: '密码', text: this.password })
        .type(InputType.Password)
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.password = val)

      Button(this.loading ? '登录中...' : '登录')
        .margin({ top: 20 })
        .backgroundColor(this.loading ? '#BDBDBD' : '#4CAF50')
        .fontColor(Color.White)
        .onClick(async () => {
          if (this.loading) return;

          if (!this.username) {
            promptAction.showToast({ message: '请输入账号' });
            return;
          }
          if (!this.password) {
            promptAction.showToast({ message: '请输入密码' });
            return;
          }

          this.loading = true;

          try {
            const res = await Http.post<LoginData>('/api/auth/login', {
              studentNo: this.username,
              password: this.password
            });

            if (res.code === 0) {
              Store.token = res.data.token;
              Store.studentId = res.data.studentId;
              Store.studentNo = res.data.studentNo;

              promptAction.showToast({ message: '登录成功！' });
              router.pushUrl({ url: 'pages/MainPage' });
            } else {
              promptAction.showToast({ message: res.msg || '登录失败' });
            }
          } catch (e) {
            promptAction.showToast({ message: '网络异常，请检查连接' });
          } finally {
            this.loading = false;
          }
        })

      Button('没有账号？去注册')
        .margin({ top: 20 })
        .backgroundColor('#757575')
        .fontColor(Color.White)
        .onClick(() => router.pushUrl({ url: 'pages/RegisterPage' }))
    }
    .padding(20)
  }
}
