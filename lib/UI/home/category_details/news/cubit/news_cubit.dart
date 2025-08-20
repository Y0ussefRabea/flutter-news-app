import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session18/UI/home/category_details/news/cubit/news_states.dart';

import '../../../../../API/api_manager.dart';
import '../../cubit/sources_state.dart';

class NewsCubit extends Cubit<NewsStates>{
  NewsCubit():super(NewsLoadingState());
  //todo:  1-hold data(i hold it in the SourcesStates() class

//todo:2-handle Logic:
  void getNewsBySourceId(String sourceId) async{
    //todo:loading
    try {
      emit(NewsLoadingState());
      var response = await ApiManager.getNewsBySourceId(sourceId);
      //
      if (response.status == 'error') {
        emit(NewsErrorState(errorMessage: response.message!));
      } else if (response.status == 'ok') {
        emit(NewsSuccessState(newsList: response.articles!));
      }
    }catch(e){
      emit(NewsErrorState(errorMessage: e.toString()));
    }
  }
}