import { FastMathViewModel } from '../viewmodel/FastMathViewModel'
import { VibratorUtil } from '../util/VibratorUtil'

@Component
export struct FastMathPage {
  @Consume('pageStack') pageStack: NavPathStack;

  @State private viewModel: FastMathViewModel = new FastMathViewModel(
    () => {
      VibratorUtil.vibrateSuccess()
      this.feedbackMessage = '✅ Correct!'
      setTimeout(() => {
        this.feedbackMessage = ''
        this.viewModel.generateQuestion()
      }, 1000)
    },
    () => {
      VibratorUtil.vibrateError()
      this.feedbackMessage = '❌ Wrong! Restarting...'
      setTimeout(() => {
        this.feedbackMessage = ''
        this.viewModel.generateQuestion()
      }, 1000)
    }
  )

  private feedbackMessage: string = ''

  @Builder
  renderAnswerButtons(): void {
    Column({ space: 4 }) {
      ForEach(this.viewModel.options, (option: number) => {
        Button(option.toString())
          .fontSize(15)
          .width(100)
          .height(24)
          .onClick(() => {
            this.viewModel.submitAnswer(option)
          })
      }, (option: number) => option.toString())
    }
  }


  build() {
    NavDestination() {
      Column() {
        Row() {
          Button() {
            SymbolGlyph($r('sys.symbol.arrow_left'))
              .fontColor([Color.White])
          }
          .height(27)
          .width(27)
          .onClick(() => {
            this.pageStack.pop()
          })

          Text('Fast Math')
            .fontSize(12)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
            .margin({ left: 5 })
        }
        .alignItems(VerticalAlign.Center)

        if (this.feedbackMessage !== '') {
          Text(this.feedbackMessage)
            .fontSize(13)
            .fontColor(Color.Gray)
            .margin({ bottom: 5 })
        }

        Text(this.viewModel.question)
          .fontSize(22)
          .fontColor(Color.White)
          .fontWeight(FontWeight.Medium)
          .margin({ bottom: 2 })

        this.renderAnswerButtons()
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ top: 20, bottom: 20 })
      .height('100%')
      .width('100%')
      .backgroundColor(Color.Black) // Dark background per Wearable Guidelines
    }.onReady((ctx: NavDestinationContext) => {
      this.pageStack = ctx.pathStack;
    })
    .hideBackButton(true)
  }
}