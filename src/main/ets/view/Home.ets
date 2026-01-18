//可以加一个返回页顶的悬浮按钮 用position

export class BannerClass{
  id:string ='';
  imageSrc:ResourceStr ='';
  url:string ='';


  constructor(id:string,imageSrc:ResourceStr,url:string) {
    this.id =id;
    this.imageSrc =imageSrc;
    this.url =url;
  }
}


export class ArticleClass{
  id: string = '';
  imageSrc: ResourceStr = '';
  title: string = '';
  brief: string = '';
  webUrl: string = '';

  constructor(id: string, imageSrc: ResourceStr, title: string, brief: string, webUrl: string) {
    this.id = id;
    this.imageSrc = imageSrc;
    this.title = title;
    this.brief = brief;
    this.webUrl = webUrl;
  }
}


@Component  //根据页面功能分装页面的组件再进行export来进行管理易读
export  struct Home{
  build() {
Text('这是一个首页')
  }
}





@Component
export struct Index {
  // @State message: string = '君清站';

  build() {
    Column(){
      // Text(this.message)
      //   .fontSize(24)
      //   .fontWeight(700)
      //   .width('100%')
      //   .textAlign(TextAlign.Start)
      //   .padding({left:16})
      //   .fontFamily('HarmonyHeiTi-Bold')
      //   .lineHeight(33)
      Scroll() {
        Column() {
          Banner()
          EnablementView()
          TutorialView()
        }
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .align(Alignment.TopStart)
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#f1f3f5')

  }
}
@Preview  //注解使其在预览器可以分别预览，一个文件最多用10个
@Component
export struct Banner{
  @State bannerList:Array<BannerClass>=[
    new BannerClass('1', $rawfile('HomePic/wallpaperr.jpg'), ''),
    new BannerClass('2', $rawfile('HomePic/wallpaper2.jpg'), ''),
    new BannerClass('3',$rawfile('HomePic/wallpaper3.jpg'),''),
    new BannerClass('4',$rawfile('HomePic/pic_4.png'),''),
    new BannerClass('5',$rawfile('HomePic/pic_5.png'),''),
  new BannerClass('6',$rawfile('HomePic/pic_6.png'),''),
  new BannerClass('7',$rawfile('HomePic/pic_7.png'),''),
  new BannerClass('38',$rawfile('HomePic/pic_8.png'),''),
  ]
  build() {  //这是一个空组件
    Swiper() {
      ForEach(this.bannerList,(item:BannerClass,index:number)=>{
        Image(item.imageSrc)
          .objectFit(ImageFit.Contain)
          .width('100%')
          .padding({ top: '11vp', right: '16vp', bottom: '0.00vp', left: '16vp' })
          .borderRadius(16)
      },(item:BannerClass,index:number)=>item.id)
    }
    // .displayCount(2)
    .autoPlay(true)
    .loop(true)
    .indicator(
      new DotIndicator()
        .color('#1a000000')
        .selectedColor('#0a59f7')
    )

  }
}


@Component
export struct EnablementItem{
  @Prop enablementItem:ArticleClass;
  build() {
    Column(){
      Image(this.enablementItem.imageSrc)
        .width('100%')
        .objectFit(ImageFit.Cover)
        .height(96)
        .borderRadius({
          topLeft:16,
          topRight:16
        })
      Text(this.enablementItem.title)
        .height(19)
        .width('100%')
        .fontSize(14)
        .textAlign(TextAlign.Start)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(1)
        .fontWeight(400)
        .padding({ left: 12, right: 12 })
        .margin({ top: 8 })
      Text(this.enablementItem.brief)
        .height(32)
        .width('100%')
        .fontSize(12)
        .textAlign(TextAlign.Start)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(2)
        .fontWeight(400)
        .fontColor('rgba(0, 0, 0, 0.6)')
        .padding({ left: 12, right: 12 })
        .margin({ top: 2 })
    }
    .width(160)
    .height(169)
    .borderRadius(16)
    .backgroundColor(Color.White)

  }
}



@Component
export struct TutorialItem{
  @Prop tutorialItem:ArticleClass;
  build(){
    Row(){
      Column(){
        Text(this.tutorialItem.title)
          .height(19)
          .width('100%')
          .fontSize(14)
          .textAlign(TextAlign.Start)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(1)
          .fontWeight(400)
          .padding({ left: 12, right: 12 })
          .margin({ top: 8 })
        Text(this.tutorialItem.brief)
          .height(32)
          .width('100%')
          .fontSize(12)
          .textAlign(TextAlign.Start)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .fontWeight(400)
          .fontColor('rgba(0, 0, 0, 0.6)')
          .padding({ left: 12, right: 12 })
          .margin({ top: 2 })
      }
      .height('100%')
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .margin({right:12})
      Image(this.tutorialItem.imageSrc)
        .objectFit(ImageFit.Cover)
        .height(64)
        .width(108)
        .borderRadius(16)
    }
    .width('100%')
    .height(88)
    .borderRadius(16)
    .backgroundColor(Color.White)
    .padding(12)
    .alignItems(VerticalAlign.Top)
  }
}

@Component    //学习快速的图片传递而不是一遍遍传参，现在知道的是可以用json优化，但是流程偏麻烦，还有什么办法是可以直接优化的
// 可以用class对象来装
export struct EnablementView{
  @State enablementList:Array<ArticleClass>=[
    new ArticleClass('1',$rawfile('HomePic/view.jpg'),'见到君清','要说99！！！',''),
  new ArticleClass('2',$rawfile('HomePic/pic_2_1.png'),'便利店','师傅你看外面！',''),
    new ArticleClass('3',$rawfile('HomePic/pic_2_2.png'),'机场','是师姐诶！',''),
    new ArticleClass('4',$rawfile('HomePic/pic_2_3.png'),'啥？','就不告诉你说了什么嘻嘻',''),
  ]
  build() {
    Column() {
      Text('简讯')
        .fontColor('#182431')
        .fontSize(16)
        .fontWeight(500)
        .fontFamily('HarmonyHeiTi-medium')
        .textAlign(TextAlign.Start)
        .padding({ left: 16 })
        .margin({ bottom: 8.5 })
        .textOverflow({overflow:TextOverflow.Ellipsis})

      Grid() {
        ForEach(this.enablementList, (item: ArticleClass) => {
          GridItem() {
            EnablementItem({ enablementItem: item })
          }
        }, (item: ArticleClass) => item.id)
      }
      .rowsTemplate('1fr')
      .columnsGap(8)
      .scrollBar(BarState.Off)
      .height(169)
      .padding({ top: 2, left: 16, right: 16 })

    }
    .margin({ top: 18 })
    .alignItems(HorizontalAlign.Start)
    .width('100%')
  }
}

@Component
export struct TutorialView{
  @State tutorialList:Array<ArticleClass>=[   //图片也可以分文件夹放
    new ArticleClass('1',$rawfile('HomePic/pic_3.png'),'神兽饲养指南','相信大家都有遇到收养神兽的经历吧，饲养不好可是可能会导致神兽离家出走。。。作者亲身经历哎呀总之就是测试一下有没有用凑字数来的你管我写什么我不行了怎么还没填满呃呃呃呃呃呃呃呃呃就这样吧，，，',''),
    new ArticleClass('2',$rawfile('HomePic/pic_3_1.png'),'我要上学啦！','你怎么知道我要和小白一起上学啦啦啦啦啦',''),
    new ArticleClass('3',$rawfile('HomePic/pic_3_2.png'),'求助帖！','我怎么老是被迫开嘲讽呜呜呜呜呜呜呜呜呜呜',''),
  ]
  build() {
    Column(){
      Text('随便说说')
        .fontColor('#182431')
        .fontSize(16)
        .fontWeight(500)
        .fontFamily('HarmonyHeiTi-medium')
        .textAlign(TextAlign.Start)
        .padding({ left: 16 })
        .margin({ bottom: 8.5 })

      List({space:12}){
        ForEach(this.tutorialList,(item:ArticleClass)=>{
          ListItem(){
            TutorialItem({tutorialItem:item})
          }
        },(item:ArticleClass)=>item.id)
      }
      .width('100%')
      .scrollBar(BarState.Off)
      .padding({left:16,right:16})
    }
    .margin({top:18})
    .alignItems(HorizontalAlign.Start)
  }
}