import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session18/API/api_manager.dart';
import 'package:session18/UI/home/category_details/cubit/sources_state.dart';

class SourcesCubit extends Cubit<SourcesStates>{
  SourcesCubit():super(SourceLoadingState());

  //todo:  1-hold data(i hold it in the SourcesStates() class

//todo:2-handle Logic:
void getSources(String sourceId) async{
  //todo:loading
  try {
    emit(SourceLoadingState());
    var response = await ApiManager.getSources(sourceId);
    //
    if (response.status == 'error') {
      emit(SourceErrorState(errorMessage: response.message!));
    } else if (response.status == 'ok') {
      emit(SourceSuccessState(sourcesList: response.sources!));
    }
  }catch(e){
    emit(SourceErrorState(errorMessage: e.toString()));
  }
}
  }
