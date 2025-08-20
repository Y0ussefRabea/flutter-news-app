//todo:this class holds the states that may happen when retrieving data  like loading,error,success
import '../../../../model/NewsResponse.dart';
import '../../../../model/SourceResponse.dart';

abstract class SourcesStates{}
class SourceLoadingState extends SourcesStates{}
class SourceErrorState extends SourcesStates{
  String errorMessage;
  SourceErrorState({required this.errorMessage});
}
class SourceSuccessState extends SourcesStates{
  List<Sources>sourcesList;
  SourceSuccessState({required this.sourcesList});
}
class SourceInitialState extends SourcesStates{}