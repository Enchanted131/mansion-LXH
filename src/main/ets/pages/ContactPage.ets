import { util } from '@kit.ArkTS';
import json from '@ohos.util.json';
const alphabets = ['#', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K',
  'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z'];

class Contact{
  public key:string=util.generateRandomUUID(true);
  public  name:string|Resource;
  public icon:Resource;

  constructor(name:string|Resource,icon:Resource) {
    this.name=name;
    this.icon=icon;
  }
}
class  ContactsGroup{
  public  title:string='';
  public contacts:Array<object>|null=null;
  public key:string='';
}

export class ContactsGroupDataSource implements IDataSource{
  private list:object[]=[];

  constructor(list:object[]) {
    this.list =list;

  }
  totalCount(): number {
    return this.list.length;
  }
  getData(index: number): object {
    return this.list[index];
  }
  registerDataChangeListener(listener: DataChangeListener): void {

  }
  unregisterDataChangeListener(listener: DataChangeListener): void {

  }
}

export let contactsGroups:object[]=[
  {
    title:'A',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'B',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'C',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'D',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'E',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'F',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'G',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'H',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'I',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
  {
    title:'J',
    contacts:[
      new Contact($rawfile('AdminPic/ContactPic/LuYe.png'),$rawfile('AdminPic/ContactPic/XiaoHei.png')),
    ],
    key :util.generateRandomUUID(true)
  }as ContactsGroup,
];
export let contactsGroupDataSource:ContactsGroupDataSource=new ContactsGroupDataSource(contactsGroups);

@Entry
@Component
export struct ResponsiveScrollPositionList{
  @State selectedIndex:number=0;
  onSelectedIndexChange() {
    if (this.selectedIndex >= 0 && this.selectedIndex < alphabets.length) {
      this.listScroller.scrollToIndex(this.selectedIndex);
    }
  }
  private listScroller:Scroller=new Scroller();

  build() {
    Stack({alignContent:Alignment.End}){
      StickyHeaderList({ selectedIndex: $selectedIndex })
      AlphabetIndexer({arrayValue:alphabets, selected:0})
        .selected($$this.selectedIndex)
        .onSelect((index:number)=>{
          this.listScroller.scrollToIndex(index);
        })
    }
  }
}
@Component
export struct StickyHeaderList{
  @Link @Watch('onSelectedIndexChange') selectedIndex: number;   //用来接收父组件的参数
  
  onSelectedIndexChange() {
    // 监听selectedIndex变化的回调函数
  }
  
  @Builder
  itemHead(text:string){
    Text(text)
      .fontSize(20)
      .backgroundColor('#fff1f3f5')
      .width('100%')
      .padding(5)

  }
  @Builder
  itemEnd(index:number){
    Button({type:ButtonType.Circle}){
      Image($rawfile('AdminPic/ContactPic/cancel.png'))
        .width(40)
        .height(40)
        .backgroundColor('#f3f3f3')
        .borderRadius('100%')
    }.onClick(()=>{

    })
  }
  build() {
    Column(){
      Text('会馆联系簿')
        .fontSize(20)
        .backgroundColor('#fff1f3f5')
        .width('100%')
        .padding(5)
      List(){
        LazyForEach(contactsGroupDataSource,(itemGroup:ContactsGroup)=>{
          ListItemGroup({header:this.itemHead(itemGroup.title)}){
            if(itemGroup.contacts){
              LazyForEach(new ContactsGroupDataSource(itemGroup.contacts),(item:Contact)=>{
                ListItem(){
                  Row(){
                    Image(item.icon).width(40).height(40).margin(10)
                      .borderRadius('100%')
                    Text(item.name).fontSize(20)
                  }.width('100%').justifyContent(FlexAlign.Start)
                }.swipeAction({
                  end:{
                    builder:()=>{
                      this.itemEnd(this.selectedIndex);
                    }
                  }       //字母序的联动还有问题
                })
              },(item:Contact)=>JSON.stringify(item))
            }
          }
        },(itemGroup:ContactsGroup)=>JSON.stringify(itemGroup))
      }.sticky(StickyStyle.Header)
      .onScrollIndex((firstIndex:number)=>{
        this.selectedIndex = firstIndex;
      })
      .onScrollStop(() => {
        this.selectedIndex = -1;
      })
    }
  }
}


// class ContactGroup{    //还要做点进去的联系人展示页
//   name:string='';
//   profile_picture:ResourceStr='';
//   phone_number:number=0;
//   key:string='';
//
//   constructor(name:string,profile_picture:ResourceStr,phone_number:number,key:string) {
//     this.name=name;
//     this.profile_picture=profile_picture;
//     this.phone_number=phone_number;
//     this.key=key;
//   }
//
// }
//
//
// @Component
// @Preview
// struct ContactPage {
//   @State contactGroup:Array<ContactGroup>=[
// new ContactGroup('LuYe',$rawfile('AdminPic/ContactPic/LuYe.png'),123456),
//     new ContactGroup('xiaohei',$rawfile('AdminPic/ContactPic/XiaoHei.png'),321654),
//   ]
//
//
//  @Builder
//  itemHead(text:string){
//    Text(text)
//      .fontSize(20)
//      .backgroundColor('#fff1f3f5')
//      .width('100%')
//      .padding(5)
//  }
//   private listScroller: Scroller = new Scroller();
//
//   build() {
//     Column(){
//     Text('妖灵会馆联系簿')
//     Stack({ alignContent: Alignment.Bottom }) {
//       List({  scroller: this.listScroller }){  //可以用一个大的foreach循环去装东西。。。但是要怎么让他们自动分组，，，，
//         ListItemGroup({header:this.itemHead('A')}){
//           ForEach(this.contactGroup,(item:ContactGroup)=>{
//             ListItem(){
//               Row(){
//                 Image(item.profile_picture)
//                   .width(50)
//                   .borderRadius('100%')
//                 Column(){
//                   Text(item.name)
//                   Text(`${item.phone_number}`)
//                 }
//               }
//               .alignItems(VerticalAlign.Center)
//               .height('70')
//               .width('100%')
//             }.height('auto')
//             .width('100%')
//           })
//         }
//         ListItemGroup({header:this.itemHead('C')}){
//         }
//       }.sticky(StickyStyle.Header)
//       Button('返回顶部（虽然好像不用')
//       .onClick(() => {
//         this.listScroller.scrollToIndex(0);
//       })
//     }
//
//
//   }
//   }
// }


