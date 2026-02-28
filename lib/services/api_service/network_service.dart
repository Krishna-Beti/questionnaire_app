import 'package:dio/dio.dart';
import 'package:questionnaire_app/core/constants/uri.dart';
import 'package:questionnaire_app/models/questions_model.dart';
import 'package:retrofit/retrofit.dart';
part 'network_service.g.dart';

@RestApi(baseUrl: "")
abstract class NetworkService {
  factory NetworkService(
    Dio dio,
  ) = _NetworkService;

  @GET(gkQuestionsUrl)
  Future<List<QuestionsModel>> getGkQuestions();

  @GET(mathsQuestionsUrl)
  Future<List<QuestionsModel>> getMathsQuestions();

}