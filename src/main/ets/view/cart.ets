import{BusinessError}from '@kit.BasicServicesKit';
import { cItem,cartItem}from '../model/carts'
import { util}from'@kit.ArkTS';
@Component
export  struct Cart{
@State totalQuantity:number=0
 @State CartList:cartItem[]=[]
@State totalPrice:number=0
  onCarChange=()=>{
let selectList = this.CartList.filter((item:cartItem)=>item.isSelect)
    this.totalQuantity=selectList.reduce((sum:number,item:cartItem)=>sum+item.quantity,0)
    this.totalPrice=selectList.reduce((sum:number,item:cartItem)=>sum+item.TotalPrice(),0)
  }
  getCartList(){  //用函数来装，实际上生命周期相当于是告诉编译什么时候使用这个函数
    try {
      this.getUIContext().getHostContext()?.resourceManager.getRawFileContent('cart.json',
        (error:BusinessError,value:Uint8Array) => {//进行一个解码，资源管理器
          const textDecoder =util.TextDecoder.create("utf-8");//解码
          const res =textDecoder.decodeToString(value, { stream: false });
          let data:cItem[]=JSON.parse(res) as cItem[]
          data.forEach((item: cItem)=>{
          this.CartList.push(new cartItem(item.id,item.image,item.name,item.vipPrise,item.price,item.quantity,item.isSelect))
           })
          console.log(`ifGet${res}`)
        })
    } catch (error) {
      // TODO: Implement error handling.
      console.error(`getting data errror${error}`)
    }
  }
  aboutToAppear(): void {
    this.getCartList()
  }
  build() {
RelativeContainer(){
  Row(){
    Text(`购物车(${this.totalQuantity})`)
  }
  .height(50)
  .alignRules({
    top:{anchor:'__container__',align:VerticalAlign.Top}
  })
  .zIndex(1)
  Row(){
    Row(){
      CheckboxGroup({group:'cart'})
      Text('全选')
    }
    Row(){
      Text('合计：')
      Text(`${this.totalPrice}`)
    }
  }.alignRules({
    bottom:{anchor:'__container__',align:VerticalAlign.Bottom}
  })
  .zIndex(1)
  .justifyContent(FlexAlign.SpaceBetween)
  .width('100%')

  Scroll(){
    Column(){
      Text('自营')
        .fontColor('#2290aa')
        .fontSize(20)
        .textAlign(TextAlign.Start)
        .width(350)
      List(){
        ForEach(this.CartList,(item:cartItem)=>{
          ListItem(){
CartList({
  currentItem:item,
  onCarChange:this.onCarChange
})
          }
        })

      }.width('100%')
      .height('auto')

    }.width('100%')
    .height('auto')
.padding({top:50})

  }.scrollBar(BarState.Off)

}
    .width('100%')
.height('100%')
.backgroundColor('#f3f3f3')
  }
}

@Component
 struct CartList{
@ObjectLink currentItem:cartItem  //创建的实例
  onCarChange?:()=>void

  build() {
    Row(){
      Checkbox({group:'cart'})
        .select(this.currentItem.isSelect)
        .onChange((isChecked: boolean) => { // 关键：接收系统返回的选中状态
          if (this.onCarChange) {
            this.currentItem.isSelect = isChecked; // 直接赋值，而非取反
            this.onCarChange(); // 触发父组件重新计算总数
          }
        })
      Image(this.currentItem.image)
        .width(60)
        .margin({ left: 20, right: 10 })
        .backgroundColor(Color.White)

      Column(){
        Text(this.currentItem.name)
          .margin({bottom:30})
        Row(){
          Column(){
            Text(`会员价${this.currentItem.vipPrise}`)
              .fontColor('#db5c5c')
              .fontSize(15)
            Text(`普通价${this.currentItem.price}`)
              .fontColor('#acbdb3')
              .fontSize(10)
              .decoration({ type: TextDecorationType.LineThrough })
          }
          .alignItems(HorizontalAlign.Start)
          Row(){
            Text('-')
              .onClick(()=>{
                this.currentItem.minus()
                if(this.onCarChange){
                  this.onCarChange()
                }
              })
              .border({
                width:1,
                color:'#c8e0e4'
              })
              .width(30)
              .height(30)
              .textAlign(TextAlign.Center)
              .fontColor('#c8e0e4')
            Text(`${this.currentItem.quantity}`)
              .border({
                width:1,
                color:'#dfe6ec'
              })
              .width(30)
              .height(30)
              .textAlign(TextAlign.Center)
            Text('+')
              .onClick(()=>{
                this.currentItem.add()
                if(this.onCarChange){
                  this.onCarChange()
                }
              })
              .border({
                width:1,
                color:'#dfe6ec'
              })
              .width(30)
              .height(30)
              .textAlign(TextAlign.Center)
          }

        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)

      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)


    }.width('100%')
    .padding(10)
    .border({
      width: { bottom: 1 },
      color: '#ddd'

    })
}
}