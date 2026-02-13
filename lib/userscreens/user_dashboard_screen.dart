import 'package:flutter/material.dart';
import 'package:supabase_demo/view_models/dashboard_viewmodel.dart';
import 'package:provider/provider.dart';


class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});

  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {

  @override
  void initState() {
    super.initState();
    context.read<DashboardViewmodel>().init();
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<DashboardViewmodel>();
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome ${vm.userName}',style: TextStyle(
            color: Colors.white,
            
          ),),
          backgroundColor: Theme.of(context).colorScheme.primary,

      ),
      body: Column(
        children: [
          ElevatedButton.icon(
            icon: Icon(Icons.camera_alt_rounded),
            // onPressed: () => vm.captureAndSave(name as String),
            onPressed: () async {
              vm.takePhoto();
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            label: const Text("Capture"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: vm.records.length,
              itemBuilder: (_, i){
                final r = vm.records[i];

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(r['image_url']),
                      // child: Image.network(r['image_url'],),
                    ),
                    title: Text('Name : ${vm.userName}'),
                    subtitle: Column(
                      children: [
                        Text('Latitude : ${r['latitude']}',
                        ),
                        Text('Longitude : ${r['longitude']}')
                      ],
                    ),
                  ),
                );
            }),
          )
        ],
      ),
    );
  }
}