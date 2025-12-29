import router from '@ohos.router';
import { Http } from '../utils/http';
import { Store } from '../common/store';
import promptAction from '@ohos.promptAction';
import type { ApiResponse } from '../common/types';

interface Resume {
  id?: number;
  studentId: number;
  content: string;
  updateTime?: string;
}

@Entry
@Component
export struct ResumePage {
  @State resume: Resume = {
    id: 0,
    studentId: Store.studentId,
    content: ''
  };

  @State loading: boolean = true;

  async onPageShow() {
    const res: ApiResponse<Resume> = await Http.get<Resume>(
      `/api/resume/my?studentId=${Store.studentId}`,
      Store.token
    );

    if (res.code === 0 && res.data) {
      this.resume = res.data;
    } else {
      promptAction.showToast({ message: '加载简历失败：' + res.msg });
    }

    this.loading = false;
  }

  async saveResume() {
    const res = await Http.post<null>(
      `/api/resume/save?studentId=${Store.studentId}`,
      { content: this.resume.content },
      Store.token
    );

    if (res.code === 0) {
      promptAction.showToast({ message: '保存成功' });
    } else {
      promptAction.showToast({ message: '保存失败：' + res.msg });
    }
  }

  build() {
    Column() {
      Text('我的简历')
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 });

      if (this.loading) {
        Text('加载中...')
          .fontSize(16)
          .fontColor(Color.Gray);
      }

      if (!this.loading) {
        Text('简历内容')
          .fontSize(18)
          .margin({ bottom: 10 });

        // TextArea 必须包在 Column 中
        Column() {
          TextArea({
            text: this.resume.content,
            placeholder: '请输入你的简历内容（模拟）'
          })
            .onChange((value: string) => {
              this.resume.content = value;
            });
        }
        .height('60%')
        .margin({ bottom: 20 });

        Button('保存简历')
          .width('100%')
          .fontSize(18)
          .backgroundColor('#4CAF50')
          .fontColor(Color.White)
          .onClick(() => this.saveResume());
      }
    }
    .padding(20);
  }
}
