class PaginationModel {
  int? currentPage;
  int? lastPage;
  int? perPage;
  int? total;

  PaginationModel({this.currentPage, this.lastPage, this.perPage, this.total});

  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      PaginationModel(
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        perPage: json["per_page"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "last_page": lastPage,
    "per_page": perPage,
    "total": total,
  };
}
