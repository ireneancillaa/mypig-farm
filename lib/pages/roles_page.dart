import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypig_farm/controller/roles_controller.dart';
import 'package:mypig_farm/widgets/role_card.dart';

class RolesPage extends GetView<RolesController> {
  const RolesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final statusBarTop = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFEEFEF8),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 80),
            padding: EdgeInsets.fromLTRB(20, statusBarTop + 14, 20, 14),
            decoration: const BoxDecoration(color: Color(0xFF549553)),
            child: Obx(
              () => Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                controller.userName.value,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          controller.userRole.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  const _HeaderAction(icon: Icons.search),
                  const SizedBox(width: 10),
                  const _HeaderAction(icon: Icons.person),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                itemCount: controller.roles.length,
                separatorBuilder: (_, _) => const SizedBox(height: 22),
                itemBuilder: (context, index) {
                  final role = controller.roles[index];
                  return RoleCard(
                    role: role,
                    onTap: () => controller.openHome(role),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.24),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 30),
    );
  }
}
