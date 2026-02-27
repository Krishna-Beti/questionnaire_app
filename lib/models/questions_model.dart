class QuestionsModel {
  String? createdAt;
  String? title;
  List<String>? options;
  int? answerIndex;
  String? id;

  QuestionsModel(
      {this.createdAt, this.title, this.options, this.answerIndex, this.id});

  QuestionsModel.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    title = json['title'];
    options = json['options'].cast<String>();
    answerIndex = json['answerIndex'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['title'] = this.title;
    data['options'] = this.options;
    data['answerIndex'] = this.answerIndex;
    data['id'] = this.id;
    return data;
  }
}
