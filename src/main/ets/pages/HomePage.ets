import {Index}from'../view/Home'
import {admins}from'../view/admins'
import {personal}from'../view/personal'
import {Cart}from'../view/cart'

@Entry
@Component
struct HomePage {
  @State currentIndex:number=0;
@Builder
showTabBar (title:string,selectIndex:number,normal:string,activeImage:string){
  Column(){
    Image($r(this.currentIndex === selectIndex? activeImage:normal))
      .width(30)
Text(title)
  .fontColor(this.currentIndex === selectIndex?'#72873a':Color.Black)
  }
}
  build() {
Tabs({barPosition:BarPosition.End,index:$$this.currentIndex}){
  TabContent(){   //在这里搞一个搜索框出来，这里主要是放组件主要的布置是Home ets
  Column(){
    Search()
      .searchButton('搜索')  //输入字符,内置的搜索系统
    Text('欢迎加入妖灵会馆 ! !')  //改一下图片循环数量，用数组循环
      .fontColor('#2290aa')
      .fontSize(20)
      .textAlign(TextAlign.Start)
      .width('100%')
    Index()
  }.width('100%')
  .height('100%')
  .justifyContent(FlexAlign.Start) // 垂直方向顶部对齐
  }
  .tabBar(this.showTabBar('会馆首页',0,'app.media.HomeNo','app.media.Home3'))


  TabContent(){
    admins()
  }
  .tabBar(this.showTabBar('管理中心',1,'app.media.admin1','app.media.admin4'))
  TabContent(){
    personal()
  }
  .tabBar(this.showTabBar('个人中心',2,'app.media.Own1','app.media.admin3'))
  TabContent(){
Cart();
  }
  .tabBar(this.showTabBar('购物车',3,'app.media.cart1','app.media.cart2'));
}
  }
}