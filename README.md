# Online Game Shop App

Aplikasi toko Game online sederhana berbasis Flutter. Data produk diambil dari API eksternal, ada fitur login, cart per user, dan persistent session.

## Struktur Folder

```
lib/
|-- main.dart
|-- models/
|   |-- product_model.dart
|   |-- cart_model.dart
|   |-- cart_model.g.dart
|-- screens/
|   |-- cart
|   |   |-- cart_controller.dart
|   |   |-- cart_view.dart
|   |-- detail
|   |   |-- detail_controller.dart
|   |   |-- detail_view.dart
|   |-- home
|   |   |-- home_controller.dart
|   |   |-- home_view.dart
|   |-- login
|   |   |-- login_controller.dart
|   |   |-- login_view.dart
|   |-- main
|   |-- profile
|   |   |-- login_page.dart
|   |   |-- main_page.dart
|   |   |-- home_page.dart
|   |   |-- product_detail_page.dart
|   |   |-- cart_page.dart
|   |   |-- profile_page.dart
|-- services/
|   |-- api_service.dart
|   |-- auth_service.dart
|   |-- hive_service.dart
|-- routes/
    |-- app_pages.dart
    |-- app_routes.dart
```

## Penjelasan Folder

- **controllers** - logika bisnis tiap halaman pake GetX
- **models** - struktur data produk dan cart item
- **pages** - semua halaman UI aplikasi
- **services** - koneksi ke API, local storage, dan autentikasi
- **widgets** - komponen UI yang dipake ulang
- **routes** - daftar named routes navigasi

---

## Library

- get - state management dan navigasi
- hive & hive_flutter - database lokal untuk cart
- shared_preferences - simpan session login
- http - request ke API
- cached_network_image - load gambar dari internet


Login: username bebas, password pakai NIM: 123230135
