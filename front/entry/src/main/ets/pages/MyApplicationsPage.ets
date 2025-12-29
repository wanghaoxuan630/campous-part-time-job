import router from '@ohos.router';
import { Http } from '../utils/http';
import { Store } from '../common/store';
import promptAction from '@ohos.promptAction';
import type { ApiResponse } from '../common/types';

interface RawApplication {
  id: number;
  jobId: number;
  applyTime: string;
  jobTitle?: string;
  status: string;
  remark: string;
  studentId: number;
}


interface ApplicationItem {
  id: number;
  jobId: number;
  applyTime: string;
  jobTitle: string;
  status: string;
  remark: string;
  studentId?: number;
}

@Entry
@Component
export struct MyApplicationsPage {
  @State list: ApplicationItem[] = [];
  @State loading: boolean = true;

  async onPageShow() {
    const studentId = Store.studentId;

    const res: ApiResponse<RawApplication[]> = await Http.get<RawApplication[]>(
      `/api/applications/my?studentId=${studentId}`,
      Store.token
    );

    if (res.code === 0) {

      console.log('后端返回数据：', JSON.stringify(res.data));

      this.list = res.data.map((raw: RawApplication): ApplicationItem => ({
        id: raw.id,
        jobId: raw.jobId,
        applyTime: raw.applyTime,
        jobTitle: raw.jobTitle ?? '未知兼职',
        status: raw.status,
        remark: raw.remark,
        studentId: raw.studentId
      }));

    } else {
      promptAction.showToast({ message: '加载失败：' + res.msg });
    }
    this.loading = false;
  }

  statusColor(status: string): string {
    switch (status) {
      case 'ACCEPTED':
        return '#4CAF50';
      case 'REJECTED':
        return '#F44336';
      default:
        return '#999999';
    }
  }

  statusText(status: string): string {
    switch (status) {
      case 'ACCEPTED':
        return '已录用';
      case 'REJECTED':
        return '未录用';
      default:
        return '待审核';
    }
  }

  build() {
    Column() {
      Text('我的报名记录')
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 20 })

      if (this.loading) {
        Text('加载中...')
          .fontSize(16)
          .fontColor(Color.Gray)
      }

      if (!this.loading && this.list.length === 0) {
        Text('暂无报名记录')
          .fontSize(16)
          .fontColor(Color.Gray)
      }

      ForEach(this.list, (item: ApplicationItem) => {
        Column() {
          Text(`兼职：${item.jobTitle}`)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 6 })

          Text(`报名时间：${item.applyTime}`)
            .fontSize(14)
            .fontColor(Color.Gray)
            .margin({ bottom: 4 })

          Text(`状态：${this.statusText(item.status)}`)
            .fontSize(14)
            .fontColor(this.statusColor(item.status))
            .margin({ bottom: 4 })

          Button('查看详情')
            .fontSize(14)
            .margin({ top: 10 })
            .onClick(() => {
              if (item.jobId !== undefined) {
                router.pushUrl({
                  url: 'pages/JobDetailViewPage',
                  params: { id: item.jobId.toString() }
                });
              } else {
                promptAction.showToast({ message: '兼职ID缺失，无法跳转' });
              }
            })
        }
        .padding(16)
        .backgroundColor('#FFFFFF')
        .borderRadius(10)
        .margin({ bottom: 12 })
        .shadow({ radius: 6, color: '#22000000' })
      })
    }
    .padding(20)
  }
}
