export  interface  cItem{
  id:string
  image:string
  name:string
  vipPrise:number
  price:number
  quantity:number
  isSelect :boolean
}

@Observed
export class  cartItem{
  id:string=''
  image:string=''
  name:string=''
  vipPrise:number=0
  price:number=0
  quantity:number=0
  isSelect :boolean=false
  constructor(id:string,image:string,name:string,vipPrice:number,price:number,quantity:number,isSelect:boolean) {
    this.id=id;
    this.image=image;
    this.name=name;
    this.vipPrise=vipPrice;
    this.price=price;
    this.quantity=quantity;
    this.isSelect=isSelect;
  }


  add(){
    if(this.quantity>=100){
      return
    }
    this.quantity++

  }
  minus(){
    if(this.quantity<=0){return}
    this.quantity--
  }
TotalPrice(){
    return this.vipPrise*this.quantity
}
}