class ReservationModel {
  final String id;
  final String deviceId;
  final String userId;
  final DateTime start;
  final DateTime end;

  ReservationModel(this.id, this.deviceId, this.userId, this.start, this.end);
}
