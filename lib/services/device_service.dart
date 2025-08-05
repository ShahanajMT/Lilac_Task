import 'dart:io';

Map<String, dynamic> getDeviceMeta() {
  return {
    "type": "web",
    "device-name": "HP Pavilion 14-EP0068TU",
    "device-os-version": Platform.operatingSystemVersion,
    "browser": "Flutter App",
    "browser_version": Platform.version,
    "user-agent": "unknown",
    "screen_resolution": "1600x900",
    "language": Platform.localeName,
  };
}