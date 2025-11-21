import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_app/features/movies/domain/entities/movie.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_bloc.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_event.dart';
import 'package:movie_app/features/movies/presentation/bloc/search_movie_state.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSearch() {
    context.read<SearchMovieBloc>().add(SearchMovieQuery(_controller.text));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search movies...',
            suffixIcon: IconButton(
              icon: const Icon(Icons.search),
              onPressed: _onSearch,
            ),
          ),
          onSubmitted: (_) => _onSearch(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<SearchMovieBloc, SearchMovieState>(
          builder: (context, state) {
            if (state is SearchMovieLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SearchMovieError) {
              return Center(child: Text(state.message));
            } else if (state is SearchMovieEmpty) {
              return const Center(child: Text('No movies found.'));
            } else if (state is SearchMovieLoaded) {
              return _SearchResultList(movies: state.results);
            }

            return const Center(
              child: Text('Start typing to search movies.'),
            );
          },
        ),
      ),
    );
  }
}

class _SearchResultList extends StatelessWidget {
  final List<Movie> movies;

  const _SearchResultList({required this.movies});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: movies.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final movie = movies[index];
        return _movieCard(context, movie);
      },
    );
  }
}

Widget _movieCard(BuildContext context, Movie movie) {
  return GestureDetector(
    onTap: () => context.push('/movie-detail', extra: movie),
    child: Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: SizedBox(
          height: 300,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              movie.posterPath != null
                  ? Image.network(
                      width: 200,
                      movie.posterPath!,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return SizedBox(
                            width: 200,
                            height: 300,
                            child: const Center(
                                child: CupertinoActivityIndicator()));
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 200,
                          height: 300,
                          color: Colors.grey[300],
                          child: const Icon(Icons.image_not_supported,
                              color: Colors.grey),
                        );
                      },
                    )
                  : SizedBox(
                    width: 200,
                    height: 300,
                  ),
              SizedBox(
                height: 16,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      const SizedBox(
                        height: 4.0,
                      ),
                      Text(
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        movie.overview ?? "",
                        style: TextStyle(),
                      ),
                                            const SizedBox(
                        height: 4.0,
                      ),
                      Text(
                        movie.releaseDate ?? "",
                        style: TextStyle(),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(movie.rating.toStringAsFixed(1)),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
