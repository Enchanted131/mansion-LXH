import{BusinessError}from '@kit.BasicServicesKit';
@Entry
@Component
struct LoginPage {
  @State userName:string='';
  @State psd:string='';
onLogin=()=>{   //控制器？
  if(this.userName==='admit'&& this.psd==='123'){ //还只是前端交互
    this.getUIContext().getRouter().pushUrl({
     url:'pages/HomePage',
    }).catch((error:BusinessError)=>{  //抓取错误
      console.log(`jump fail${error}`)
    })

  }
}
  build() {
Column(){
  Image($rawfile('LogPic/LoginLogo.png'))
    .width(200)
    .height(200)
Text('欢迎来到妖灵会馆')
  .fontColor('#4f918d')
  TextInput({placeholder:'输入用户名',text:$$this.userName})//$$双向绑定
    //onchange添加事件后端交互
    .margin(10)
    .width(350)
    .maxLength(10)
  TextInput({placeholder:'输入密码',text:$$this.psd})
    .margin(10)
    .width(350)
    .type(InputType.Password)
    .contentType(ContentType.PASSPORT_NUMBER)
  Row(){
    Text('忘记密码？')
      .fontColor('#acbdb3')
      // .onClick(()=)
    Text('没有账号？去注册')
      .fontColor('#acbdb3')
  }
  .width(350)
  .justifyContent(FlexAlign.SpaceBetween)
  Button('登录',{stateEffect:true})   //只可以有一个子组件
    .onClick(this.onLogin)      //调用这个方法，也相当于是提交表单了？
    .backgroundColor('#72873a')
}.width('100%')
.height('100%') //设置好容器大小之后才好调整位置
    .alignItems(HorizontalAlign.Center)
  }
}