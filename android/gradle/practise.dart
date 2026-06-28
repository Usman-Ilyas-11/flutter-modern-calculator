import 'dart:io';
void main(){
  /*print("Welcome");
  stdout.write("Usman");
  var name=stdin.readLineSync();
  print("Welcome $name");
  var usman=human();
  int? a; //null variable
  a=5;
  print(a);
  usman.printname("Ali Usman");
  //list
  var list1=[1,2,3,4,5];
  print(list1[0]);
  list1.add(50);
  list1.replaceRange(0, 2, [30,20,40]);*/
  //maps key(unique) value pair in dart(un-ordered)
   var map={
     'key1':12,
     'key2':'Usman',
     'key3':true
   };
   map['key1']='Usman Ilyas';
   print(map);

   var map1=Map();
//final runtime pr vlaue hugi lakn cnage nai hugi
//const complie time value no chnage



}

class human{
  void printname(String name){
    print(name);
  }
}