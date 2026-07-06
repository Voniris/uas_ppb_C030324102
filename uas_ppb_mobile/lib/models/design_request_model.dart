class DesignRequestModel {
  final int id;
  final int userId;
  final String? clientName;
  final String? companyName;
  final int serviceTypeId;
  final String serviceTypeName;
  final String projectDescription;
  final String? targetAudience;
  final String? desiredFeatures;
  final String status;
  final DateTime? createdAt;

  DesignRequestModel({
    required this.id,
    required this.userId,
    this.clientName,
    this.companyName,
    required this.serviceTypeId,
    required this.serviceTypeName,
    required this.projectDescription,
    this.targetAudience,
    this.desiredFeatures,
    required this.status,
    this.createdAt,
  });

  factory DesignRequestModel.fromJson(Map<String, dynamic> json) {
    final serviceType = json['service_type'];
    final user = json['user'];

    return DesignRequestModel(
      id: json['id'],
      userId: json['user_id'],
      clientName: user != null
          ? '${user['first_name'] ?? ''} ${user['last_name'] ?? ''}'.trim()
          : null,
      companyName: user != null ? user['company_name'] : null,
      serviceTypeId: json['service_type_id'],
      serviceTypeName: serviceType != null ? (serviceType['name'] ?? '-') : '-',
      projectDescription: json['project_description'] ?? '',
      targetAudience: json['target_audience'],
      desiredFeatures: json['desired_features'],
      status: json['status'] ?? 'Pending',
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
    );
  }
}
