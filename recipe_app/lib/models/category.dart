class Category{
  String id;
  String name;
  String thumbnail;
  String description;

  Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.description,
  });

  Category.fromJson(Map<String, dynamic> json)
      : id = json['idCategory'],
        name = json['strCategory'],
        thumbnail = json['strCategoryThumb'],
        description = json['strCategoryDescription'];

  Map<String, dynamic> toJson() => {
        'idCategory': id,
        'strCategory': name,
        'strCategoryThumb': thumbnail,
        'strCategoryDescription': description,
      };

}