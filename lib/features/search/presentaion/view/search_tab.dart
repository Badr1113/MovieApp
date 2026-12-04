import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/core/dependency_injection/di.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/core/widgets/custom_text_field.dart';
import 'package:movie/core/widgets/movie_card.dart';
import 'package:movie/features/main_layout/presentation/view_model/main_layout_view_model.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  late final MainLayoutViewModel viewModel;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    viewModel = getIt.get<MainLayoutViewModel>();
  }

  @override
  void dispose() {
    controller.dispose();
    viewModel.close();
    super.dispose();
  }

  void search(String query) {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      viewModel.reset();
      return;
    }
    viewModel.getMovies(queryTerm: trimmedQuery);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider.value(
        value: viewModel,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              CustomTextField(
                hintText: 'Search',
                isSearch: true,
                textEditingController: controller,
                getController: search,
                onChanged: search,
                prefixIcon: const Icon(
                  Icons.search,
                  color: ColorManager.white,
                  size: 26,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<MainLayoutViewModel, MoviesState>(
                  builder: (context, state) {
                    if (controller.text.trim().isEmpty) {
                      return const _SearchEmptyState();
                    }
                    if (state is MoviesLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.primaryYellow,
                        ),
                      );
                    }
                    if (state is MoviesErrorState) {
                      return Center(
                        child: Text(
                          state.message ?? 'Failed to search movies',
                          style: const TextStyle(
                            color: ColorManager.white,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    if (state is MoviesSuccessState) {
                      if (state.movies.movies.isEmpty) {
                        return const _SearchEmptyState();
                      }
                      return NotificationListener<ScrollNotification>(
                        onNotification: (scrollInfo) {
                          if (scrollInfo.metrics.pixels ==
                              scrollInfo.metrics.maxScrollExtent) {
                            viewModel.getMovies(
                              queryTerm: controller.text.trim(),
                              isLoadingMore: true,
                            );
                          }
                          return false;
                        },
                        child: GridView.builder(
                          padding: const EdgeInsets.only(bottom: 16),
                          itemCount: state.movies.movies.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                mainAxisExtent: 279,
                              ),
                          itemBuilder: (context, index) {
                            return MovieCard(movie: state.movies.movies[index]);
                          },
                        ),
                      );
                    }
                    return const _SearchEmptyState();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchEmptyState extends StatelessWidget {
  const _SearchEmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 190,
        height: 170,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 12,
              child: Icon(
                Icons.movie_filter_rounded,
                size: 120,
                color: ColorManager.primaryYellow,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
