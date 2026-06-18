import 'dart:async';

/*
Tujuan:
Mencegah request API terlalu sering.

Sangat penting untuk:

search
autocomplete
filter realtime

Contoh penggunaan search
final debounce =
    Debounce();

TextField(
  onChanged: (value) {

    debounce.run(() {

      ref
          .read(
        searchProvider
            .notifier,
      )
          .search(value);
    });
  },
)
Tanpa debounce

Ketik:

flutter

API terpanggil:

f
fl
flu
flut
flutt
flutte
flutter

7 request

Dengan debounce

Hanya:

flutter

1 request


*/

class Debounce {
  Debounce({this.milliseconds = 500});

  final int milliseconds;

  Timer? _timer;

  void run(void Function() action) {
    _timer?.cancel();

    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
