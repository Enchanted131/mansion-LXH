import{BusinessError}from '@kit.BasicServicesKit';


@Component
export  struct admins{
  build() {
Column(){
  Text('会馆联系簿')
    .onClick(()=>{
      this.getUIContext().getRouter().pushUrl({url:'pages/ContactPage'}).catch((error:BusinessError)=>{  //抓取错误
        console.log(`jump fail${error}`)//自己写回调，wait你自己会返回吗
      })
    })
}
  }
}