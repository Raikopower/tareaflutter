import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';

class PlannerScreen extends StatefulWidget {
  const PlannerScreen({super.key});
  @override
  State<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends State<PlannerScreen> {
  int _selectedDay = 0;

  final _days  = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];
  final _dates = ['15',  '16',  '17',  '18',  '19',  '20',  '21'];

  final Map<int, List<_Task>> _tasks = {
    0: [
      _Task('Revisión de diseño',      '09:00 – 10:30', 'Trabajo'),
      _Task('Reunión de producto',     '11:30 – 12:30', 'Reunión'),
      _Task('Reporte semanal',         '14:00 – 15:00', 'Admin'),
      _Task('Métricas de campaña',     '16:30 – 17:30', 'Marketing'),
    ],
    1: [
      _Task('Sprint planning',  '09:00 – 11:00', 'Reunión'),
      _Task('Code review',      '14:00 – 16:00', 'Trabajo'),
    ],
    2: [
      _Task('Workshop UX',    '10:00 – 13:00', 'Formación'),
      _Task('1:1 con manager','17:00 – 17:30', 'Reunión'),
    ],
    3: [
      _Task('Preparar Q4',       '09:00 – 12:00', 'Trabajo'),
      _Task('Demo cliente',      '15:00 – 16:00', 'Reunión'),
    ],
    4: [_Task('Retrospectiva', '10:00 – 11:00', 'Reunión')],
    5: [],
    6: [],
  };

  @override
  Widget build(BuildContext context) {
    final tasks = _tasks[_selectedDay] ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Planificador',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/new-task'),
            icon: const Icon(Icons.add, color: AppColors.primary, size: 18),
            label: const Text('Nueva', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: Column(
        children: [
          // Week selector
          Container(
            height: 72,
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: 7,
              itemBuilder: (_, i) {
                final selected = i == _selectedDay;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = i),
                  child: Container(
                    width: 48,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: selected ? AppColors.primary : AppColors.border,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _days[i],
                          style: TextStyle(
                            fontSize: 11,
                            color: selected ? Colors.white70 : AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _dates[i],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: selected ? Colors.white : AppColors.text,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Task list
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text('Sin tareas este día',
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 15)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: tasks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => _TaskTile(task: tasks[i]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/new-task'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final _Task task;
  const _TaskTile({required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 13, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text(task.time,
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    const SizedBox(width: 10),
                    Text(task.tag,
                        style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Task {
  final String title, time, tag;
  _Task(this.title, this.time, this.tag);
}
