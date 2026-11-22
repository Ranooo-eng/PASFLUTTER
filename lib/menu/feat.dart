import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ujian/controller/team_controller.dart';

class FeatPage extends StatelessWidget {
  const FeatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TeamController controller = Get.put(TeamController());

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMessage.isNotEmpty) {
        return Center(
          child: Text(
            controller.errorMessage.value,
            style: const TextStyle(color: Colors.red),
          ),
        );
      }

      if (controller.teamList.isEmpty) {
        return const Center(child: Text('Tidak ada data tim.'));
      }

      return ListView.builder(
        itemCount: controller.teamList.length,
        itemBuilder: (context, index) {
          final team = controller.teamList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: team.strBadge.isNotEmpty
                  ? Image.network(
                      team.strBadge,
                      width: 50,
                      height: 50,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.shield, size: 40),
                    )
                  : const Icon(Icons.shield, size: 40),
              title: Text(
                team.strTeam,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(team.strStadium),
            ),
          );
        },
      );
    });
  }
}