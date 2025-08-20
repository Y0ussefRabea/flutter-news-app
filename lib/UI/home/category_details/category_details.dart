import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session18/API/api_manager.dart';
import 'package:session18/UI/home/category_details/cubit/sources_cubit.dart';
import 'package:session18/UI/home/category_details/cubit/sources_state.dart';
import 'package:session18/UI/home/category_details/source/source_tab_widget.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:session18/model/category.dart';

class CategoryDetails extends StatefulWidget {
  CategoryClass category;
  CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  SourcesCubit sourceCubit = SourcesCubit();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    sourceCubit.getSources(widget.category.id);
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(context) => sourceCubit,
      child: BlocBuilder<SourcesCubit, SourcesStates>(
        builder: (context, state) {
          if (state is SourceLoadingState) {
            return Center(child: CircularProgressIndicator(color: Colors.grey));
          } else if (state is SourceErrorState) {
            return Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.errorMessage,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.grayColor,
                    ),
                    onPressed: () {
                      sourceCubit.getSources(widget.category.id);
                      setState(() {});
                    },
                    child: Text(
                      AppLocalizations.of(context)!.tryAgain,
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ),
                ],
              ),
            );
          } else if (state is SourceSuccessState) {
            return SourceTabWidget(sourcesList: state.sourcesList);
          }
          return Container();//todo: this line is unreachable
        },
      ),
    );
    //FutureBuilder(
    //     future: ApiManager.getSources(widget.category.id),
    //     builder: (context, snapshot) {
    //       if(snapshot.connectionState==ConnectionState.waiting){
    //         //todo:loading process
    //         return Center(
    //           child: CircularProgressIndicator(
    //             color:Colors.grey,
    //           ),
    //         );
    //       }
    //       //todo:error from client
    //       else if(snapshot.hasError){
    //         return Center(
    //           child: Column(
    //             crossAxisAlignment: CrossAxisAlignment.center,
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             children: [
    //               Text(AppLocalizations.of(context)!.somethingWentWrong,style: Theme.of(context).textTheme.labelMedium,),
    //               ElevatedButton(
    //                 style: ElevatedButton.styleFrom(
    //                   backgroundColor: AppColors.grayColor
    //                 ),
    //                   onPressed: (){
    //                     ApiManager.getSources(widget.category.id);
    //                     setState(() {
    //                     });
    //                   },
    //                   child: Text(AppLocalizations.of(context)!.tryAgain,style: Theme.of(context).textTheme.labelMedium)
    //               )
    //             ],
    //           ),
    //         );
    //       }
    //       //todo:error from server(server response=>error)
    //        if(snapshot.data?.status!='ok'){
    //         return Column(
    //           children: [
    //             Text(snapshot.data!.message!,style: Theme.of(context).textTheme.labelMedium,),
    //             ElevatedButton(
    //                 onPressed: (){
    //                   ApiManager.getSources(widget.category.id);
    //                   setState(() {
    //
    //                   });
    //                 },
    //               style: ElevatedButton.styleFrom(
    //                 backgroundColor: Theme.of(context).canvasColor,
    //                 foregroundColor:Theme.of(context).primaryColor
    //               ),
    //                 child: Text(AppLocalizations.of(context)!.tryAgain,style: Theme.of(context).textTheme.labelSmall),
    //             )
    //           ],
    //         );
    //       }
    //       //todo:success from server(server response=>success)
    //       var sourceList=snapshot.data?.sources??[];
    //        return SourceTabWidget(sourcesList: sourceList);
    //     },
    // );
  }
}
