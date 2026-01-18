export  interface PItem{
id :string,
name:string;
desc:string;
price:string;
picture:string;
orderNum:number;
}

export  class ProductItem{
  pItem:PItem={
    id :'',
    name:'',
    desc:'',
    price:'',
    picture:'',//初值
    orderNum:0,
  }
  constructor(pItem:PItem) {
    this.pItem=pItem
  }
}