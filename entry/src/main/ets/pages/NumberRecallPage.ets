import { NumberRecallViewModel } from '../viewmodel/NumberRecallViewModel'
import { VibratorUtil } from '../util/VibratorUtil'

@Component
export struct NumberRecallPage {
  @Consume('pageStack') pageStack: NavPathStack;
  @State private feedbackMessage: string = ''
  @State private viewModel: NumberRecallViewModel = new NumberRecallViewModel(
    () => {
      VibratorUtil.vibrateSuccess()
      this.feedbackMessage = '✅ Correct!'
      setTimeout(() => {
        this.feedbackMessage = ''
        this.viewModel.addDigit()
        this.viewModel.userInput = ''
        this.viewModel.showSequence = true
        this.startSequenceTimer()
      }, 1000)
    },
    () => {
      VibratorUtil.vibrateError()
      this.feedbackMessage = '❌ Wrong! Restarting...'
      setTimeout(() => {
        this.feedbackMessage = ''
        this.viewModel.resetGame()
        this.startSequenceTimer()
      }, 1000)
    }
  )

  startSequenceTimer() {
    setTimeout(() => {
      this.viewModel.showSequence = false
    }, 2000)
  }

  aboutToAppear() {
    this.startSequenceTimer()
  }

  build() {
    NavDestination() {
      Column() {
        Row() {

          Button() {
            Image($r('app.media.ic_arrow_left'))
              .foregroundColor(Color.White)
          }
          .height(17)
          .width(17)
          .onClick(() => {
            this.pageStack.pop()
          })

          Text('Number Recall')
            .fontSize(12)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
            .margin({ left: 5 })
        }
        .alignItems(VerticalAlign.Center)
        .margin({ bottom: 5 })

        if (this.feedbackMessage !== '') {
          Text(this.feedbackMessage)
            .fontSize(13)
            .fontColor(Color.Gray)
            .margin({ bottom: 5 })
        }

        if (this.viewModel.showSequence) {
          Text(this.viewModel.sequence.join(''))
            .fontSize(23)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Medium)
            .margin({ bottom: 10 })
        } else {
          Column() {
            TextInput({ placeholder: 'Enter number' })
              .width(100)
              .fontColor(Color.White)
              .backgroundColor(Color.Gray)
              .fontSize(17)
              .textAlign(TextAlign.Center)
              .onChange((value: string) => {
                this.viewModel.userInput = value
              })
              .margin({ bottom: 10 })

            Button('Submit')
              .fontSize(13)
              .margin({ top: 3 })
              .onClick(() => {
                this.viewModel.submitAnswer()
              })
          }
        }
        Blank()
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