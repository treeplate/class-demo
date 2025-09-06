class Class{
  Class(this.name){
    print("Created instance of Class.");
  }
  static Class fakeConstructor(String name) => Class(name); 
  final String field = "a field";
  final String name;
  @deprecated
  String get getter => "a getter";
  set setter(String value) {
    print("Set setter \"setter\" of instance of Class called \$$name to \$$value.");
  }
  String method(String parameter) => "a method with \$$parameter";
}
void main() {
  Class instance = Class("instance");
  Class instanceFromFakeConstructor = Class.fakeConstructor("instanceFromFakeConstructor");
	instance.setter = "value";
  String getterValue = instance.getter;
  String fieldValue = instance.field;
  String methodValue = instance.method("parameter");
  String name = instance.name;
  print("List of stored values of \$$name:\n$getterValue\n$fieldValue\n$methodValue");
}