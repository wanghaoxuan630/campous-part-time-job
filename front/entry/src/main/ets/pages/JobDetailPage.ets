import router from '@ohos.router';
import { Http } from '../utils/http';
import { Store } from '../common/store';
import promptAction from '@ohos.promptAction';
import { JobDetailParams } from '../common/types';
import type { ApiResponse } from '../common/types';


interface JobDetail {
  id: number;
  title: string;
  salary: string;
  location: string;
  description: string;
  type: string;
  workTime: string;
}

@Entry
@Component
export struct JobDetailPage {
  @State job: JobDetail | null = null;
  @State loading: boolean = true;
  @State errorMsg: string = '';

  async onPageShow() {
    const params = router.getParams() as JobDetailParams;

    if (!params?.id || isNaN(Number(params.id))) {
      this.errorMsg = '无效的兼职ID';
      this.loading = false;
      return;
    }

    const res = await Http.get<JobDetail>(`/api/jobs/${params.id}`, Store.token);

    if (res.code === 0 && res.data) {
      this.job = res.data;
    } else {
      this.errorMsg = res.msg || '加载失败';
    }

    this.loading = false;
  }

  async applyJob() {
    if (!this.job) return;

    const studentId = Store.studentId;

    const res: ApiResponse<null> = await Http.post<null>(
      `/api/applications/apply?jobId=${this.job.id}&studentId=${studentId}`,
      {},
      Store.token
    );

    if (res.code === 0) {
      promptAction.showToast({ message: '报名成功，等待审核' });
    } else {
      promptAction.showToast({ message: '报名失败：' + (res.msg || '未知错误') });
    }
  }


  build() {
    Column() {
      Text('兼职详情')
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      Button('← 返回')
        .fontSize(16)
        .margin({ bottom: 20 })
        .onClick(() => router.back())

      // 加载中
      if (this.loading) {
        Text('加载中...')
          .fontSize(16)
          .fontColor(Color.Gray)
      }

      // 加载失败
      if (!this.loading && this.errorMsg) {
        Text('加载失败：' + this.errorMsg)
          .fontSize(16)
          .fontColor(Color.Red)
      }

      // 展示详情
      if (!this.loading && this.job) {
        Column() {
          Text(this.job.title)
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 10 })

          Text(`类型：${this.job.type}`)
            .fontSize(16)
            .margin({ bottom: 6 })

          Text(`薪资：${this.job.salary}`)
            .fontSize(16)
            .margin({ bottom: 6 })

          Text(`时间：${this.job.workTime}`)
            .fontSize(16)
            .margin({ bottom: 6 })

          Text(`地点：${this.job.location}`)
            .fontSize(16)
            .margin({ bottom: 6 })

          Text('兼职描述')
            .fontSize(18)
            .margin({ top: 20, bottom: 6 })

          Text(this.job.description)
            .fontSize(16)
            .fontColor(Color.Gray)

          // ⭐⭐⭐ 新增：立即报名按钮 ⭐⭐⭐
          Button('立即报名')
            .fontSize(18)
            .margin({ top: 30 })
            .backgroundColor('#4CAF50')
            .fontColor(Color.White)
            .borderRadius(8)
            .padding({ top: 10, bottom: 10, left: 20, right: 20 })
            .onClick(() => this.applyJob())
        }
      }
    }
    .padding(20)
  }
}
