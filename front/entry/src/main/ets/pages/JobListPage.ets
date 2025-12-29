import router from '@ohos.router';
import { Http } from '../utils/http';
import { Store } from '../common/store';
import promptAction from '@ohos.promptAction';
import { JobDetailParams } from '../common/types';

interface JobItem {
  id: number;
  title: string;
  salary: string;
  location: string;
  description: string;
  type: string;
  workTime: string;
}

interface SelectOption {
  value: string;
  text: string;
}

@Entry
@Component
export struct JobListPage {
  @State jobs: JobItem[] = [];
  @State selectedIndex: number = 0;

  private jobTypes: SelectOption[] = [
    { value: '全部', text: '全部' },
    { value: '家教', text: '家教' },
    { value: '校园内勤', text: '校园内勤' },
    { value: '活动协助', text: '活动协助' },
    { value: '图书整理', text: '图书整理' }
  ];

  async aboutToAppear() {
    const res = await Http.get<JobItem[]>('/api/jobs', Store.token);
    if (res.code === 0) {
      this.jobs = res.data;
    } else {
      promptAction.showToast({ message: '加载失败：' + res.msg });
    }
  }

  build() {
    Column() {
      Text('兼职列表')
        .fontSize(26)
        .margin({ bottom: 20 })

      Text('筛选类型')
        .fontSize(18)
        .margin({ bottom: 6 })

      Select(this.jobTypes)
        .selected(this.selectedIndex)
        .onSelect((index: number) => {
          this.selectedIndex = index;
        })
        .margin({ bottom: 20 })

      List() {
        ForEach(
          this.jobs.filter((job: JobItem) => {
            const selectedType = this.jobTypes[this.selectedIndex].value;
            return selectedType === '全部' || job.type.includes(selectedType);
          }),
          (job: JobItem) => {
            ListItem() {
              Column() {
                Text(job.title)
                  .fontSize(20)
                  .fontWeight(FontWeight.Bold)

                Text(job.salary)
                  .fontSize(16)
                  .margin({ top: 4 })

                Text(job.location)
                  .fontSize(14)
                  .fontColor(Color.Gray)
                  .margin({ top: 4 })

                Text(job.workTime)
                  .fontSize(14)
                  .fontColor(Color.Gray)
                  .margin({ top: 4 })
              }
              .padding(12)
              .backgroundColor('#F7F7F7')
              .borderRadius(8)
              .margin({ bottom: 10 })
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/JobDetailPage',
                  params: {
                    id: job.id.toString()
                  } as JobDetailParams
                });
              })
            }
          }
        )
      }
    }
    .padding(20)
  }
}
