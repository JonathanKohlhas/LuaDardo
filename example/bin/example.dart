import 'package:lua_dardo/lua.dart';

Future<void> main(List<String> arguments) async {
  LuaState state = LuaState.newState();
  state.openLibs();
//   state.loadString(r'''
// a=10
// while( a < 20 ) do
//    print("a value is", a)
//    a = a+1
// end
// ''');
  state.loadString(r'''
function make_counter(a)
  local count = 0
  return function()
    count = count + a
    return count
  end, function()
    count = count - a
    return count
  end
end

inc,dec = make_counter(1)
print(inc())
print(inc())
print(inc())
print(inc())
print(dec())
print(dec())
print(inc())
print(dec())
print(dec())
''');

  state.call(0, 0);

//   final bin = state.dump(-1);

//   final file = File("./printThing.luao");
//   await file.writeAsBytes(bin);

  // final newState = LuaState.newState();
  // newState.openLibs();
  // final newFile = File("./printThing.luao");
  // final binFromFile = await newFile.readAsBytes();
  // newState.load(binFromFile, "thing", null);
  // newState.call(0, 0);
}
