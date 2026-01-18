import { util}from'@kit.ArkTS';
import{BusinessError}from '@kit.BasicServicesKit';
import {PItem,ProductItem}from '../model/product'



@Entry
@Component
struct ok{
  @State ProductList:ProductItem[]=[]
  getProductList(){  //用函数来装，实际上生命周期相当于是告诉编译什么时候使用这个函数
    try {
      this.getUIContext().getHostContext()?.resourceManager.getRawFileContent('product.json',
        (error:BusinessError,value:Uint8Array) => {//进行一个解码，资源管理器
        const textDecoder =util.TextDecoder.create("utf-8");//解码
        const res =textDecoder.decodeToString(value, { stream: false });
        let data:PItem[]=JSON.parse(res) as PItem[]
        data.forEach((item: PItem)=>{
          this.ProductList.push(new ProductItem(item))
        })
        console.log(`ifGet${res}`)
      })
    } catch (error) {
      // TODO: Implement error handling.
      console.error(`getting data errror${error}`)
    }
  }
  aboutToAppear(): void {
    this.getProductList()
  }
  build() {
 Column(){
   Text('新鲜好物 ')
     .fontSize(22)
     .padding(10)
   List({space:10}){
     ForEach(this.ProductList,(item:ProductItem)=>{
       ListItem(){
Column(){
  Image(item.pItem.picture)
    .padding({top:0})
  Text(item.pItem.name)
  Text(`￥${item.pItem.price}`)
    .padding({left:10})
    .fontColor(Color.Red)
}
       }
       .backgroundColor(Color.Orange)
       .padding(10)
     }, (item:ProductItem)=>JSON.stringify(item))

   }
   .height('100%')
   .width('100%')
   .lanes(2 ,10)
   .scrollBar(BarState.Off)
 }
 .height('100%')
    .width('100%')
    .padding(10)
  }
}