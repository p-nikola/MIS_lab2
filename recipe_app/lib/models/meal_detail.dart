class MealDetail {
  String id;
  String name;
  String thumbnail;
  String instructions;
  String youtubeLink;
  List<String> ingredients;

  MealDetail({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.instructions,
    required this.youtubeLink,
    required this.ingredients,
  });

  MealDetail.fromJson(Map<String, dynamic> json)
      : id = json['idMeal'],
        name = json['strMeal'],
        thumbnail = json['strMealThumb'],
        instructions = json['strInstructions'],
        youtubeLink = json['strYoutube'] ?? '',
        ingredients = _extractIngredients(json);
  
  static List<String> _extractIngredients(Map<String, dynamic> json) {
    List<String> items = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty &&
          ingredient != "") {
        items.add("$ingredient - $measure");
      }
    }

    return items;
  }
    
}