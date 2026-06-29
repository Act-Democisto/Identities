#! sh
# if tools/mkar_tk dir, do remains
# else, cd to the dir, then do same
curr=`pwd`
target=tools/mkar_tk
if [["$curr" == *"$target"]]; then
else
  move_dir
fi
move_dir () {
}
cd mkar_tk
run_build () {
dart pub get
dart compile exe --target-os android --target-arch arm64 -o ../mkar ./bin/mkar.dart
dart compile exe --target-os linux --target-arch arm64 -o ../mkarl ./bin/mkar.dart
dart compile exe --target-os windows --target-arch x64 -o ../$1.exe ./bin/mkar.dart
}
