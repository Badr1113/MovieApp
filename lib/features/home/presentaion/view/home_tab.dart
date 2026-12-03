import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/core/widgets/movie_card.dart';
import 'package:movie/features/main_layout/data/data_source_impl/movie_api_remote_data_source.dart';
import 'package:movie/features/main_layout/data/repo_impl/movie_repo_impl.dart';
import 'package:movie/features/main_layout/domin/usecases/movies_usecase.dart';
import 'package:movie/features/main_layout/presentation/view_model/main_layout_view_model.dart';

class HomeTab extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late MainLayoutViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = MainLayoutViewModel(
      moviesUseCase: MoviesUseCase(
        repo: MovieRepoImpl(remoteDataSource: MovieApiRemoteDataSource()),
      ),
    );
    // viewModel.getMovies();
  }

  @override
  void dispose() {
    viewModel.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider.value(
        value: viewModel,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              BlocBuilder<MainLayoutViewModel, MoviesState>(
                builder: (context, state) {
                  return NotificationListener<ScrollNotification>(
                    onNotification: (scrollInfo) {
                      if (scrollInfo.metrics.pixels ==
                          scrollInfo.metrics.maxScrollExtent) {
                        context.read<MainLayoutViewModel>().getMovies(
                          isLoadingMore: true,
                        );
                      }
                      return true;
                    },
                    child: switch (state) {
                      MoviesSuccessState() => Expanded(
                        child: GridView.builder(
                          itemBuilder: (context, index) {
                            return MovieCard(movie: state.movies.movies[index]);
                          },
                          itemCount: state.movies.movies.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 2,
                                mainAxisExtent: 250,
                                mainAxisSpacing: 10,
                                // childAspectRatio: 50 ,
                              ),
                        ),
                      ),

                      MoviesLoadingState() => Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.white,
                        ),
                      ),
                      MoviesErrorState() => Center(
                        child: Text(
                          state.message!,
                          style: TextStyle(
                            color: ColorManager.white,
                            fontSize: 24,
                          ),
                        ),
                      ),

                      MoviesInitialState() => SizedBox(),
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
