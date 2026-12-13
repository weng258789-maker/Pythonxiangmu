import { BusinessError } from '@kit.BasicServicesKit';
import { router, promptAction, window } from '@kit.ArkUI';
import { webview } from '@kit.ArkWeb';
import Logger from '../common/utils/Logger';
import { CommonConstants } from '../common/constants/CommonConstants';
import { ArkTSFunModel } from '../model/ProductModel';

const TAG: string = '[IndexPage]';
const maxHeight: number = 170;
const minHeight: number = 100;
const differenceValue: number = maxHeight - minHeight;
// 手册场景4默认关闭自定义滚动回调；改为 true 可演练场景1。
const ENABLE_NESTED_SCROLL_DEMO: boolean = false;

@Entry
@Component
struct IndexPage {
  private controller: webview.WebviewController = new webview.WebviewController();
  private swiperController: SwiperController = new SwiperController();
  @State currentIndex: number = 0;
  @State yOffset: number = 0;
  @State swiperData: Resource[] = [$r('app.media.banner1'), $r('app.media.banner2')];
  @State NestedScrollModeF: NestedScrollMode = NestedScrollMode.PARENT_FIRST;
  @State NestedScrollModeB: NestedScrollMode = NestedScrollMode.SELF_FIRST;
  @StorageProp('topRectHeight') topRectHeight: number = 0;
  @State statusBarHeight: number = 0;
  @State sliderBarHeight: number = 0;
  @State @Watch('updateStatus') webCanBack: boolean = false;
  @State webCanForward: boolean = false;
  private arkTSObj: ArkTSFunModel = {
    jumpOrderConfirm: (detailStr: string) => this.jumpOrderConfirm(detailStr)
  };

  aboutToAppear(): void {
    window.getLastWindow(getContext(this), (err: BusinessError, windowClass: window.Window) => {
      if (err.code) {
        Logger.error(TAG, 'Failed to obtain window: ' + JSON.stringify(err));
        return;
      }
      try {
        const area = windowClass.getWindowAvoidArea(window.AvoidAreaType.TYPE_SYSTEM);
        this.statusBarHeight = px2vp(area.topRect.height);
        this.sliderBarHeight = px2vp(area.bottomRect.height);
        windowClass.setWindowLayoutFullScreen(true).catch((error: BusinessError) => {
          Logger.error(TAG, JSON.stringify(error));
        });
      } catch (error) {
        Logger.error(TAG, JSON.stringify(error));
      }
    });
  }

  updateStatusBar(isDarkMode: boolean = false): void {
    window.getLastWindow(getContext(this)).then((windowClass: window.Window) => {
      return windowClass.setWindowSystemBarProperties({
        statusBarColor: isDarkMode ? '#000000' : '#F1F3F5',
        statusBarContentColor: isDarkMode ? '#FFFFFF' : '#000000'
      });
    }).catch((error: BusinessError) => {
      Logger.error(TAG, 'Failed to update status bar: ' + JSON.stringify(error));
    });
  }

  onPageShow(): void { this.updateStatusBar(this.webCanBack); }
  onPageHide(): void { this.updateStatusBar(false); }
  updateStatus(): void { this.updateStatusBar(this.webCanBack); }

  onBackPress(): boolean {
    if (this.webCanBack) {
      this.controller.backward();
      return true;
    }
    return false;
  }

  jumpOrderConfirm(detailStr: string): void {
    router.pushUrl({
      url: 'pages/OrderConfirmPage',
      params: { statusBarHeight: this.statusBarHeight, sliderBarHeight: this.sliderBarHeight, detailStr }
    }).catch((error: BusinessError) => {
      Logger.error(TAG, 'Failed to open order: ' + JSON.stringify(error));
    });
  }

  build() {
    Scroll() {
      Column() {
        Row() {
          Swiper(this.swiperController) {
            ForEach(this.swiperData, (item: Resource) => {
              Image(item).width('100%').height(60)
            })
          }
          .width('100%')
          .height(60)
          .loop(true)
          .autoPlay(true)
          .interval(3000)
          .indicator(true)
          .onChange((index: number) => { this.currentIndex = index; })
        }
        .borderStyle(BorderStyle.Solid)
        .borderWidth(2)
        .borderColor('#F7F7F7')
        .borderRadius(2)
        .width('100%')
        .height(ENABLE_NESTED_SCROLL_DEMO ? maxHeight - this.yOffset : 92)
        .backgroundColor('#F1F3F5')
        .justifyContent(FlexAlign.Center)

        Column() {
          Web({ src: $rawfile('product_list.html'), controller: this.controller })
            .nestedScroll({ scrollForward: this.NestedScrollModeF, scrollBackward: this.NestedScrollModeB })
            .layoutWeight(1)
            .overScrollMode(OverScrollMode.NEVER)
            .javaScriptProxy({
              object: this.arkTSObj,
              name: 'arkTSFunObj',
              methodList: ['jumpOrderConfirm'],
              controller: this.controller
            })
            .onConfirm(() => {
              promptAction.showToast({ message: $r('app.string.toast_msg'), duration: CommonConstants.TOAST_DURATION });
              return false;
            })
            .onPageEnd(() => {
              this.webCanBack = this.controller.accessBackward();
              this.webCanForward = this.controller.accessForward();
            })
          Row() {
            Button() {
              Image(this.webCanBack ? $r('app.media.ic_back_on') : $r('app.media.ic_back_off'))
                .width($r('app.float.img_size')).aspectRatio(1)
            }
            .width($r('app.float.btn_size')).aspectRatio(1)
            .backgroundColor($r('app.color.common_bg'))
            .enabled(this.webCanBack)
            .onClick(() => { this.controller.backward(); })
            Button() {
              Image(this.webCanForward ? $r('app.media.ic_next_on') : $r('app.media.ic_next_off'))
                .width($r('app.float.img_size')).aspectRatio(1)
            }
            .width($r('app.float.btn_size')).aspectRatio(1)
            .backgroundColor($r('app.color.common_bg'))
            .enabled(this.webCanForward)
            .onClick(() => { this.controller.forward(); })
            Button() {
              Image($r('app.media.ic_home')).width($r('app.float.img_size')).aspectRatio(1)
            }
            .width($r('app.float.btn_size')).aspectRatio(1)
            .backgroundColor($r('app.color.common_bg'))
            .onClick(() => {
              this.controller.loadUrl($rawfile('product_list.html'));
            })
          }
          .justifyContent(FlexAlign.SpaceAround)
          .width(CommonConstants.FULL_PERCENT)
          .height($r('app.float.navi_height'))
        }
        .layoutWeight(1)
        .width('100%')
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .scrollBar(BarState.Off)
    .onScrollFrameBegin((offset: number) => {
      if (!ENABLE_NESTED_SCROLL_DEMO) {
        return { offsetRemain: offset };
      }
      this.yOffset = Math.max(0, Math.min(this.yOffset + offset, differenceValue));
      const collapsed = this.yOffset === differenceValue;
      this.NestedScrollModeF = collapsed ? NestedScrollMode.SELF_FIRST : NestedScrollMode.PARENT_FIRST;
      this.NestedScrollModeB = collapsed ? NestedScrollMode.SELF_FIRST : NestedScrollMode.PARENT_FIRST;
      this.controller.setScrollable(collapsed);
      return { offsetRemain: 0 };
    })
    .padding({ top: this.topRectHeight, bottom: this.sliderBarHeight })
    .backgroundColor($r('app.color.common_bg'))
  }
}
