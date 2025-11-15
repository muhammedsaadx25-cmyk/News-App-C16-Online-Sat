import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsly_app_online_sat/core/resources/colors_manager.dart';
import 'package:newsly_app_online_sat/data/api/models/articles_response/Article.dart';

class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});
final Article article;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      REdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),

          border: Border.all(color: ColorsManager.white, width: 2)
      ),
      child: Column(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage ?? '',
                progressIndicatorBuilder: (context, url, downloadProgress) =>
                    CircularProgressIndicator(value: downloadProgress.downloaded.toDouble()),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),),
      SizedBox(height: 10,),

      Text(article.title?? '', style: Theme.of(context).textTheme.bodyMedium,)

        ,SizedBox(height: 10,),
          Row(
            children: [
              Expanded(child: Text(article.author??'', style: Theme.of(context).textTheme.bodySmall,))
              ,Expanded(child: Text(article.publishedAt??'', style: Theme.of(context).textTheme.bodySmall,))

            ],
          )
        ],
      ),
    );
  }
}
