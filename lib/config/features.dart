/// 功能开关（编译时决定，运行时不能改）。
///
/// [aiPhotoEnabled]：AI 拍照识别及所有相关入口。默认开启；构建「无 AI 版」时传
/// `--dart-define=LEANDAILY_AI_PHOTO=false`，入口、设置页和相关说明都不再出现，
/// 代码保留，数据结构不变。
const aiPhotoEnabled = bool.fromEnvironment(
  'LEANDAILY_AI_PHOTO',
  defaultValue: true,
);
