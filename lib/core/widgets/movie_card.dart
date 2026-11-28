import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie/core/resources/color_manager.dart';
import 'package:movie/features/main_layout/domin/entities/movie_entity.dart';

class MovieCard extends StatelessWidget {
  MovieCard({required this.movie});
  MovieEntity movie;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 279.h,
      width: 189.w,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        children: [
          Image.network(movie.mediumCoverImage),
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: EdgeInsets.only(top: 13, left: 10),
            padding: EdgeInsets.all(6),
            child: Text(
              "${movie.rating.toString()} ⭐",
              style: TextStyle(
                color: ColorManager.white,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
