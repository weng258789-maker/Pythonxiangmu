export default interface ProductModel {
  id: number;
  name: string;
  img: string;
  price: number;
  sku: string;
}

export interface ArkTSFunModel {
  jumpOrderConfirm: (detailStr: string) => void;
}
