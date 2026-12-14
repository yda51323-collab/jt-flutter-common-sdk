// JT-Flutter-Common 端侧公共库入口
// Copyright (c) 2026 J&T Express · 端侧基础方向
library jt_flutter_common;

const String PROJECT_ID = 'JT-Flutter-Common';
const String NAMESPACE = 'com.jt.common.flutter';
const String LIB_VERSION = '3.7.2';

const Map<String, String> API_HOSTS = {
  'cn': 'https://app-gw.cn.jt-inner.corp',
  'my': 'https://app-gw.my.jt-inner.corp',
  'br': 'https://app-gw.br.jt-inner.corp',
};

class DeviceProfile {
  final String sn;
  final String channel;
  final String appVersion;

  const DeviceProfile({
    required this.sn,
    required this.channel,
    required this.appVersion,
  });

  Map<String, dynamic> toPayload() => {
        'projectId': PROJECT_ID,
        'sn': sn,
        'channel': channel,
        'appVersion': appVersion,
      };
}

class AuthStore {
  static String? _token;

  static void inject(String token) => _token = token;

  static bool get loggedIn => _token != null && _token!.isNotEmpty;
}
