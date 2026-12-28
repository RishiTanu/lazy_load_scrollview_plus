# lazy_load_scrollview_plus

A lightweight Flutter widget that calls a function when a list or grid nears its end.

> Work in progress. Not published on pub.dev yet.

## Features

- Works with `ListView`, `GridView` and `CustomScrollView`
- No `ScrollController` needed
- Adjustable `threshold` (default: 200 pixels)

## Usage

```dart
import 'package:lazy_load_scrollview_plus/lazy_load_scrollview_plus.dart';

LazyLoadScrollViewPlus(
  onLoadMore: fetchNextPage,
  child: ListView.builder(
    itemCount: items.length,
    itemBuilder: (context, index) => Text(items[index]),
  ),
)
```

`onLoadMore` can be called more than once near the end, so ignore calls while a page is loading.

## Roadmap

- Prevent duplicate load calls
- `hasMore` support
- Error handling with retry