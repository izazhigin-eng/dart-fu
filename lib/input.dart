import 'dart:io';


dynamic __wrapper(dynamic? Function() func ) {
  while(true){
    try{
        return func()!;
    } catch (e) {
      stdout.write("Not correct input. try next..\n\n");
    }
  }
}

String inputStr() {
  return __wrapper(stdin.readLineSync);
}

double inputDouble() {
  return __wrapper(()=>double.tryParse(stdin.readLineSync()!));
}

int inputInt() {
    return __wrapper(()=>int.tryParse(stdin.readLineSync()!));  
}

bool inputBool() {
  var inp = stdin.readLineSync()!;
  return inp == "1" || inp.toLowerCase()=="true" ? true : false;
  
}