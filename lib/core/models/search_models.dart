class SortDescriptor {
  final String propertyName; // e.g. "name"
  final String direction;    // "ASCENDING" | "DESCENDING"

  SortDescriptor({
    required this.propertyName,
    required this.direction,
  });

  Map<String, dynamic> toJson() => {
    'propertyName': propertyName,
    'direction': direction,
  };
}

class Filter {
  final String propertyName;
  final String value;
  final String? operator; // EQ, NEQ, CONTAINS_TOKEN, ...

  Filter({
    required this.propertyName,
    required this.value,
    this.operator,
  });

  Map<String, dynamic> toJson() => {
    'propertyName': propertyName,
    'value': value,
    if (operator != null) 'operator': operator,
  };
}

class FilterGroup {
  final List<Filter> filters;

  FilterGroup({required this.filters});

  Map<String, dynamic> toJson() => {
    'filters': filters.map((f) => f.toJson()).toList(),
  };
}

class DealSearchRequest {
  final List<SortDescriptor>? sorts;
  final List<String>? properties;
  final List<FilterGroup>? filterGroups;
  final int? limit;
  final String? after;

  DealSearchRequest({
    this.sorts,
    this.properties,
    this.filterGroups,
    this.limit,
    this.after,
  });

  Map<String, dynamic> toJson() => {
    if (sorts != null)
      'sorts': sorts!.map((s) => s.toJson()).toList(),
    if (properties != null) 'properties': properties,
    if (filterGroups != null)
      'filterGroups': filterGroups!.map((g) => g.toJson()).toList(),
    if (limit != null) 'limit': limit,
    if (after != null) 'after': after,
  };
}

class ProductSearchRequest {
  final List<SortDescriptor>? sorts;
  final List<String>? properties;
  final List<FilterGroup>? filterGroups;
  final int? limit;
  final String? after;

  ProductSearchRequest({
    this.sorts,
    this.properties,
    this.filterGroups,
    this.limit,
    this.after,
  });

  Map<String, dynamic> toJson() => {
    if (sorts != null)
      'sorts': sorts!.map((s) => s.toJson()).toList(),
    if (properties != null) 'properties': properties,
    if (filterGroups != null)
      'filterGroups': filterGroups!.map((g) => g.toJson()).toList(),
    if (limit != null) 'limit': limit,
    if (after != null) 'after': after,
  };
}