import router from '@ohos.router';
import { Http } from '../utils/http';
import { ApiResponse } from '../common/types';
import promptAction from '@ohos.promptAction';

@Entry
@Component
struct RegisterPage {
  @State username: string = '';
  @State name: string = ''; // ✅ 新增姓名字段
  @State password: string = '';
  @State confirmPassword: string = '';
  @State loading: boolean = false;

  build() {
    Column() {
      Text('校园兼职系统注册')
        .fontSize(24)
        .margin({ bottom: 20 })

      // 账号输入框
      TextInput({ placeholder: '账号', text: this.username })
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.username = val)

      // 姓名输入框 ✅ 新增
      TextInput({ placeholder: '姓名', text: this.name })
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.name = val)

      // 密码输入框
      TextInput({ placeholder: '密码', text: this.password })
        .type(InputType.Password)
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.password = val)

      // 确认密码
      TextInput({ placeholder: '确认密码', text: this.confirmPassword })
        .type(InputType.Password)
        .margin({ top: 10 })
        .backgroundColor(Color.White)
        .onChange(val => this.confirmPassword = val)

      // 注册按钮
      Button(this.loading ? '注册中...' : '注册')
        .margin({ top: 20 })
        .backgroundColor(this.loading ? '#BDBDBD' : '#2196F3')
        .fontColor(Color.White)
        .onClick(async () => {
          if (this.loading) return;

          if (!this.username) {
            promptAction.showToast({ message: '请输入账号' });
            return;
          }
          if (!this.name) {
            promptAction.showToast({ message: '请输入姓名' });
            return;
          }
          if (!this.password) {
            promptAction.showToast({ message: '请输入密码' });
            return;
          }
          if (this.password !== this.confirmPassword) {
            promptAction.showToast({ message: '两次密码不一致' });
            return;
          }

          this.loading = true;
          promptAction.showToast({ message: '正在注册...' });

          const res: ApiResponse<null> = await Http.post<null>('/api/auth/register', {
            studentNo: this.username,
            name: this.name, // ✅ 注册请求中添加 name
            password: this.password
          });

          this.loading = false;

          if (res.code === 0) {
            promptAction.showToast({ message: '注册成功，请登录！' });
            router.pushUrl({ url: 'pages/LoginPage' });
          } else {
            promptAction.showToast({ message: res.msg || '注册失败，请稍后再试' });
          }
        })

      // 返回登录
      Button('返回登录')
        .margin({ top: 20 })
        .backgroundColor('#757575')
        .fontColor(Color.White)
        .onClick(() => {
          router.pushUrl({ url: 'pages/LoginPage' });
        })
    }
    .padding(20)
  }
}
