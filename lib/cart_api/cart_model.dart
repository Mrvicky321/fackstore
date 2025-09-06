class CartModel {
  int? id;
  int? userId;
  String? date;

  CartModel(this.id, this.userId, this.date);


   static CartModel jsonToModel(Map<String,dynamic>data){
     return CartModel(data["id"], data["userId"], data["date"]);
  }


}