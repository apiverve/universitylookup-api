/// Response models for the University Lookup API.

/// API Response wrapper.
class UniversitylookupResponse {
  final String status;
  final dynamic error;
  final UniversitylookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UniversitylookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UniversitylookupResponse.fromJson(Map<String, dynamic> json) => UniversitylookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UniversitylookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the University Lookup API.

class UniversitylookupData {
  dynamic domain;
  dynamic isAcademicDomain;
  dynamic matchType;
  dynamic matchedDomain;
  num? count;
  num? totalMatches;
  List<UniversitylookupDataUniversitiesItem>? universities;

  UniversitylookupData({
    this.domain,
    this.isAcademicDomain,
    this.matchType,
    this.matchedDomain,
    this.count,
    this.totalMatches,
    this.universities,
  });

  factory UniversitylookupData.fromJson(Map<String, dynamic> json) => UniversitylookupData(
      domain: json['domain'],
      isAcademicDomain: json['isAcademicDomain'],
      matchType: json['matchType'],
      matchedDomain: json['matchedDomain'],
      count: json['count'],
      totalMatches: json['totalMatches'],
      universities: (json['universities'] as List?)?.map((e) => UniversitylookupDataUniversitiesItem.fromJson(e)).toList(),
    );
}

class UniversitylookupDataUniversitiesItem {
  String? id;
  String? name;
  List<String>? aliases;
  String? country;
  String? countryCode;
  String? stateProvince;
  String? city;
  String? address;
  String? zip;
  num? latitude;
  num? longitude;
  String? timezone;
  List<String>? domains;
  String? website;
  String? phone;
  num? ipedsUnitId;
  String? control;
  String? level;
  String? highestDegree;
  bool? offersUndergraduate;
  bool? offersGraduate;
  bool? hbcu;
  bool? tribal;
  bool? landGrant;
  String? locale;
  String? sizeBand;
  dynamic system;
  UniversitylookupDataUniversitiesItemStats? stats;

  UniversitylookupDataUniversitiesItem({
    this.id,
    this.name,
    this.aliases,
    this.country,
    this.countryCode,
    this.stateProvince,
    this.city,
    this.address,
    this.zip,
    this.latitude,
    this.longitude,
    this.timezone,
    this.domains,
    this.website,
    this.phone,
    this.ipedsUnitId,
    this.control,
    this.level,
    this.highestDegree,
    this.offersUndergraduate,
    this.offersGraduate,
    this.hbcu,
    this.tribal,
    this.landGrant,
    this.locale,
    this.sizeBand,
    this.system,
    this.stats,
  });

  factory UniversitylookupDataUniversitiesItem.fromJson(Map<String, dynamic> json) => UniversitylookupDataUniversitiesItem(
      id: json['id'],
      name: json['name'],
      aliases: (json['aliases'] as List?)?.cast<String>(),
      country: json['country'],
      countryCode: json['countryCode'],
      stateProvince: json['stateProvince'],
      city: json['city'],
      address: json['address'],
      zip: json['zip'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      timezone: json['timezone'],
      domains: (json['domains'] as List?)?.cast<String>(),
      website: json['website'],
      phone: json['phone'],
      ipedsUnitId: json['ipedsUnitId'],
      control: json['control'],
      level: json['level'],
      highestDegree: json['highestDegree'],
      offersUndergraduate: json['offersUndergraduate'],
      offersGraduate: json['offersGraduate'],
      hbcu: json['hbcu'],
      tribal: json['tribal'],
      landGrant: json['landGrant'],
      locale: json['locale'],
      sizeBand: json['sizeBand'],
      system: json['system'],
      stats: json['stats'] != null ? UniversitylookupDataUniversitiesItemStats.fromJson(json['stats']) : null,
    );
}

class UniversitylookupDataUniversitiesItemStats {
  num? enrollmentTotal;
  num? enrollmentUndergraduate;
  num? enrollmentGraduate;
  num? studentFacultyRatio;
  num? admissionRate;
  num? tuitionInDistrict;
  num? tuitionInState;
  num? tuitionOutOfState;
  num? graduateTuitionInState;
  num? graduateTuitionOutOfState;
  num? roomAndBoard;
  String? tuitionYear;
  num? enrollmentYear;

  UniversitylookupDataUniversitiesItemStats({
    this.enrollmentTotal,
    this.enrollmentUndergraduate,
    this.enrollmentGraduate,
    this.studentFacultyRatio,
    this.admissionRate,
    this.tuitionInDistrict,
    this.tuitionInState,
    this.tuitionOutOfState,
    this.graduateTuitionInState,
    this.graduateTuitionOutOfState,
    this.roomAndBoard,
    this.tuitionYear,
    this.enrollmentYear,
  });

  factory UniversitylookupDataUniversitiesItemStats.fromJson(Map<String, dynamic> json) => UniversitylookupDataUniversitiesItemStats(
      enrollmentTotal: json['enrollmentTotal'],
      enrollmentUndergraduate: json['enrollmentUndergraduate'],
      enrollmentGraduate: json['enrollmentGraduate'],
      studentFacultyRatio: json['studentFacultyRatio'],
      admissionRate: json['admissionRate'],
      tuitionInDistrict: json['tuitionInDistrict'],
      tuitionInState: json['tuitionInState'],
      tuitionOutOfState: json['tuitionOutOfState'],
      graduateTuitionInState: json['graduateTuitionInState'],
      graduateTuitionOutOfState: json['graduateTuitionOutOfState'],
      roomAndBoard: json['roomAndBoard'],
      tuitionYear: json['tuitionYear'],
      enrollmentYear: json['enrollmentYear'],
    );
}

class UniversitylookupRequest {
  String? name;
  String? domain;
  String? email;
  String? country;
  String? state;
  int? limit;

  UniversitylookupRequest({
    this.name,
    this.domain,
    this.email,
    this.country,
    this.state,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (domain != null) 'domain': domain,
      if (email != null) 'email': email,
      if (country != null) 'country': country,
      if (state != null) 'state': state,
      if (limit != null) 'limit': limit,
    };
}
