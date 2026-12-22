enum BookingSessionStatus {
  upcoming('upcoming', 'Upcoming'),
  live('live', 'Live'),
  completed('completed', 'Completed'),
  cancelled('cancelled', 'Cancelled'),
  missed('missed', 'Missed');

  const BookingSessionStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static BookingSessionStatus? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final status in BookingSessionStatus.values) {
      if (status.apiValue == value) {
        return status;
      }
    }
    return null;
  }
}

enum SessionTimeMode {
  nearest('nearest', 'Nearest'),
  scheduled('scheduled', 'Scheduled');

  const SessionTimeMode(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static SessionTimeMode? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final mode in SessionTimeMode.values) {
      if (mode.apiValue == value) {
        return mode;
      }
    }
    return null;
  }
}

enum SessionCallMode {
  voice('voice', 'Voice'),
  video('video', 'Video');

  const SessionCallMode(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static SessionCallMode? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final mode in SessionCallMode.values) {
      if (mode.apiValue == value) {
        return mode;
      }
    }
    return null;
  }
}

enum BookingSessionRequestStatus {
  pending('pending', 'Pending'),
  accepted('accepted', 'Accepted'),
  declined('declined', 'Declined'),
  expired('expired', 'Expired'),
  cancelled('cancelled', 'Cancelled');

  const BookingSessionRequestStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static BookingSessionRequestStatus? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final status in BookingSessionRequestStatus.values) {
      if (status.apiValue == value) {
        return status;
      }
    }
    return null;
  }
}
