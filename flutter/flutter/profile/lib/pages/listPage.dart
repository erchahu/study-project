import 'package:material_ui/material_ui.dart';

class ListPage extends StatefulWidget {
  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List<Map<String, dynamic>> items = [
    {
      'title': 'Credit Check',
      'subtitle': 'Check your personal credit rating instantly to understand your standing before applying for a loan.',
      'icon': Icons.phone,
    },
    {
      'title': 'No Impact',
      'subtitle': 'Checking won’t affect your credit rating, so you can monitor your credit health worry-free.',
      'icon': Icons.credit_card,
    },
    {
      'title': 'No Impact',
      'subtitle': 'Checking won’t affect your credit rating, so you can monitor your credit health worry-free.',
      'icon': Icons.credit_card,
    },
    {
      'title': 'Credit Profile Overview',
      'subtitle': 'View your credit cards, loan limits, and repayment history at a glance to see what shapes your rating.',
      'icon': Icons.person,
    },
    {
      'title': 'Data Verification',
      'subtitle': 'Check which institutions have accessed your file and review public debt records to ensure accuracy.',
      'icon': Icons.data_usage,
    },
    {
      'title': 'Personalised Credit Insights',
      'subtitle': 'Get a personalized breakdown of your debt level and repayment capacity, along with practical tips to improve.',
      'icon': Icons.insights,
    },
    {
      'title': 'Loan Estimate',
      'subtitle':
          'Get a preliminary loan estimate to plan your finances in advance.',
      'icon': Icons.money,
    },
  ];

  @override
  void initState() {
    super.initState();
    print('initState');
  }

  @override
  void dispose() {
    super.dispose();
    print('dispose');
  }

  @override
  Widget build(BuildContext context) {
    print('build');
    return Scaffold(
      appBar: AppBar(
        title: Text('List Page'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Item 1'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  subtitle: Text('Item 1 subtitle'),
                  onLongPress: () {
                    print('Item 1 long pressed');
                  },
                  onTap: () {
                    print('Item 1 tapped');
                  },
                ),
                ListTile(title: Text('Item 2')),
                ListTile(title: Text('Item 3')),
                ListTile(title: Text('Item 4')),
                ListTile(title: Text('Item 5')),
              ],
            ),
          ),
          Container(width: double.infinity, height: 20, color: Colors.red),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(items[index]['icon']),
                  title: Text(items[index]['title']),
                  subtitle: Text(items[index]['subtitle']),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
