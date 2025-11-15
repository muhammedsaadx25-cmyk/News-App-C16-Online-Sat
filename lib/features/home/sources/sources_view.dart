import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsly_app_online_sat/core/resources/colors_manager.dart';
import 'package:newsly_app_online_sat/data/api/api_service.dart';
import 'package:newsly_app_online_sat/data/api/models/articles_response/Article.dart';
import 'package:newsly_app_online_sat/data/data_sources/articles_api_remote_data_source.dart';
import 'package:newsly_app_online_sat/data/data_sources/sources_api_remote_data_source.dart';
import 'package:newsly_app_online_sat/data/repositories_impl/articles_repository_impl.dart';
import 'package:newsly_app_online_sat/data/repositories_impl/sources_repository_impl.dart';
import 'package:newsly_app_online_sat/features/home/sources/article_item.dart';
import 'package:newsly_app_online_sat/features/home/sources/articles_view_model.dart';
import 'package:newsly_app_online_sat/features/home/sources/sources_view_model.dart';
import 'package:newsly_app_online_sat/models/category_model.dart';
import 'package:provider/provider.dart';

class SourcesView extends StatefulWidget {
  SourcesView({super.key, required this.category});

  final CategoryModel category;

  @override
  State<SourcesView> createState() => _SourcesViewState();
}

class _SourcesViewState extends State<SourcesView> {
  late SourcesViewModel sourcesViewModel;
  late ArticlesViewModel articlesViewModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  /// error occurred
  void fetchData() async {
    sourcesViewModel = SourcesViewModel(
        sourcesRepository: SourcesRepositoryImpl(
            dataSource: SourcesApiRemoteDataSource(ApiService()))
    );
    articlesViewModel = ArticlesViewModel(articlesRepository: ArticlesRepositoryImpl(datasource: ArticlesApiRemoteDataSource(apiService: ApiService())));
    await sourcesViewModel.loadSources(widget.category);

    if (sourcesViewModel.sources.isNotEmpty) {
      articlesViewModel.loadArticles(sourcesViewModel.sources[0]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: sourcesViewModel),
        ChangeNotifierProvider.value(value: articlesViewModel),
      ],

      child: Column(
        children: [
          // FutureBuilder(future: ApiService.getSources(widget.category),
          //     builder: (context, snapshot){
          //   if(snapshot.connectionState == ConnectionState.waiting){
          //     return Center(child: CircularProgressIndicator());
          //   }
          //   if(snapshot.hasError){
          //     return Center(child: Text(snapshot.error.toString()),);
          //   }
          //   List<Source> sources = snapshot.data?.sources ?? [];
          //   return   DefaultTabController(
          //       length: sources.length,
          //       child: TabBar(
          //           isScrollable: true,
          //           tabAlignment: TabAlignment.start,
          //           dividerColor: Colors.transparent,
          //           indicatorColor: ColorsManager.white,
          //           labelStyle: GoogleFonts.inter(fontSize: 16.sp,
          //               fontWeight: FontWeight.bold,
          //               color: ColorsManager.white),
          //           unselectedLabelStyle: GoogleFonts.inter(fontSize: 14.sp,
          //               fontWeight: FontWeight.w500,
          //               color: ColorsManager.white),
          //           tabs: sources
          //               .map((source) => Tab(text: source.name,))
          //               .toList()));
          //     })\
          Consumer<SourcesViewModel>(
            builder: (context, sourcesViewModel, child) {
              print("Ana da5alt el sources builder");
              if (sourcesViewModel.isLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (sourcesViewModel.errorMessage != null) {
                return Center(
                  child: Text(
                    sourcesViewModel.errorMessage!,
                    style: TextStyle(color: ColorsManager.white),
                  ),
                );
              }

              return DefaultTabController(
                length: sourcesViewModel.sources.length,
                child: TabBar(
                  onTap: (index) {
                    articlesViewModel.loadArticles(
                        sourcesViewModel.sources[index]);
                  },
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorColor: ColorsManager.white,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.white,
                  ),
                  unselectedLabelStyle: GoogleFonts.inter(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorsManager.white,
                  ),
                  tabs: sourcesViewModel.sources
                      .map((source) => Tab(text: source.name))
                      .toList(),
                ),
              );
            },
          ),
          Consumer<ArticlesViewModel>(
            builder: (context, articlesViewModel, child) {
              print("ana da5alt el articles builder");
              if (articlesViewModel.isLoading) {
                return Center(child: CircularProgressIndicator());
              }
              if (articlesViewModel.errorMessage.isNotEmpty) {
                return Center(
                  child: Text(
                    articlesViewModel.errorMessage,
                    style: TextStyle(color: ColorsManager.white),
                  ),
                );
              }
              List<Article> articles = articlesViewModel.articles;
              return Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) =>
                      ArticleItem(article: articles[index]),
                  separatorBuilder: (context, index) => SizedBox(height: 16.h),
                  itemCount: articles.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
