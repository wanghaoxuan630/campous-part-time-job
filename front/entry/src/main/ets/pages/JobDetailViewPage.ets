import router from '@ohos.router'; import { Http } from '../utils/http'; import { Store } from '../common/store'; import { JobDetailParams } from '../common/types'; import type { ApiResponse } from '../common/types';

interface JobDetail { id: number; title: string; salary: string; location: string; description: string; type: string; workTime: string; }

@Entry @Component export struct JobDetailViewPage { @State job: JobDetail | null = null; @State loading: boolean = true; @State errorMsg: string = '';

  async onPageShow() { const params = router.getParams() as JobDetailParams;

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

  build() { Column() { Text('兼职详情') .fontSize(26) .fontWeight(FontWeight.Bold) .margin({ bottom: 20 })

    Button('← 返回')
      .fontSize(16)
      .margin({ bottom: 20 })
      .onClick(() => router.back())

    if (this.loading) {
      Text('加载中...')
        .fontSize(16)
        .fontColor(Color.Gray)
    }

    if (!this.loading && this.errorMsg) {
      Text('加载失败：' + this.errorMsg)
        .fontSize(16)
        .fontColor(Color.Red)
    }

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
      }
    }
  }
  .padding(20)

  } }