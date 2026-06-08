import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Android 协作项目',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Android 真机运行'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const String teamSlogan = '携手并进，共创精彩';
  
  static const List<String> teamMembers = [
    '组长 - 仓库管理、PR审核、组织真机运行',
    '组员A - 标题和口号',
    '组员B - 成员信息',
    '组员C - Android 真机任务',
    '组员D - 证据说明和README',
    '组员E - 测试设备，实验信息',
    '组员F - 完善README文档',
  ];

  static const List<String> androidTasks = [
    '1. 主电脑配置 Flutter & Android SDK 环境',
    '2. 手机开启“开发者选项”和“USB调试”',
    '3. 用数据线连接手机，并授权电脑调试',
    '4. 终端执行 adb devices，确认状态为 device',
    '5. 终端执行 flutter devices，确认识别到手机',
    '6. 运行 flutter run，将应用安装到真机',
    '7. 在手机上验证应用界面和功能',
    '8. 用第二部手机拍摄手持真机运行照片',
  ];

  static const List<String> evidenceNotes = [
    '✓ Flutter 环境配置完成',
    '✓ Android 真机连接成功',
    '✓ 应用成功安装到真机',
    '✓ 真机运行截图已保存',
    '✓ README 文档已更新',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection('小组口号', [teamSlogan], Colors.blue),
            _buildSection('成员列表', teamMembers, Colors.green),
            _buildSection('Android 真机运行任务', androidTasks, Colors.orange),
            _buildSection('证据说明', evidenceNotes, Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<String> items, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 12),
              Column(
                children: items.map((item) => _buildListItem(item)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}