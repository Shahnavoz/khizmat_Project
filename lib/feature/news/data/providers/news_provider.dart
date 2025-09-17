import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/news/data/models/news_model.dart';
import 'package:khizmat_e_hukumat/feature/news/data/repos/news_service.dart';

final newsServiceProvider = Provider((ref) => NewsService());

final newsNotifierProvider = StateNotifierProvider<NewsNotifier, NewsState>((
  ref,
) {
  final service = ref.read(newsServiceProvider);
  return NewsNotifier(service);
});

class NewsState {
  final List<Content> contents;
  final int currentPage;
  final int totalPages;
  final bool isLoading;

  NewsState({
    required this.contents,
    required this.currentPage,
    required this.totalPages,
    required this.isLoading,
  });

  NewsState copyWith({
    List<Content>? contents,
    int? currentPage,
    int? totalPages,
    bool? isLoading,
  }) {
    return NewsState(
      contents: contents ?? this.contents,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  factory NewsState.initial() {
    return NewsState(
      contents: [],
      currentPage: 0,
      totalPages: 3,
      isLoading: false,
    );
  }
}

class NewsNotifier extends StateNotifier<NewsState> {
  final NewsService _service;

  NewsNotifier(this._service) : super(NewsState.initial());

  bool get hasNextPage => state.currentPage < state.totalPages;

  Future<void> loadNextPage({int size = 6}) async {
    if (state.isLoading || !hasNextPage) return;

    state = state.copyWith(isLoading: true);

    final response = await _service.getNewsContent(
      page: state.currentPage,
      size: size,
    );

    state = state.copyWith(
      contents: [...state.contents, ...response!.content],
      currentPage: state.currentPage + 1,
      totalPages: response.totalPages,
      isLoading: false,
    );
  }
}
