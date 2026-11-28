import 'package:cached_network_image/cached_network_image.dart';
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
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16),
            child: CachedNetworkImage(
              imageUrl: movie.mediumCoverImage,

              placeholder: (_, _) => Center(
                child: CircularProgressIndicator(
                  color: ColorManager.white,
                  padding: EdgeInsets.all(20),
                ),
              ),
              errorWidget: (_, _, _) => Icon(Icons.broken_image),
            ),
          ),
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
