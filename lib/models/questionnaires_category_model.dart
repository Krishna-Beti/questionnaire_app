class QuestionnairesCategoryModel {
  String qId;
  String qTitle;
  String qDescription;
  String categoryType;

  QuestionnairesCategoryModel({required this.qId, required this.qTitle, required this.qDescription, required this.categoryType});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['qId'] = this.qId;
    data['qTitle'] = this.qTitle;
    data['qDescription'] = this.qDescription;
    data['categoryType'] = this.categoryType;
    return data;
  }
}
