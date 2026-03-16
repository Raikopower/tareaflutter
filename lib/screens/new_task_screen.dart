import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});
  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  int _priority = 1;
  int _category = 0;
  bool _reminder = false;

  final _categories = ['Trabajo', 'Personal', 'Reunión', 'Admin', 'Estudio'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Nueva Tarea',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Título
            _Label('Nombre de la tarea'),
            const SizedBox(height: 6),
            const TextField(
              decoration: InputDecoration(hintText: 'Ej: Revisar propuesta...'),
            ),
            const SizedBox(height: 18),

            // Descripción
            _Label('Descripción'),
            const SizedBox(height: 6),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(hintText: 'Descripción opcional...'),
            ),
            const SizedBox(height: 18),

            // Categoría
            _Label('Categoría'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(_categories.length, (i) {
                final selected = i == _category;
                return GestureDetector(
                  onTap: () => setState(() => _category = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.surface,
                      border: Border.all(
                        color: selected ? AppColors.primary : AppColors.border,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _categories[i],
                      style: TextStyle(
                        fontSize: 13,
                        color: selected ? Colors.white : AppColors.text,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 18),

            // Fecha y Hora
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Fecha'),
                      const SizedBox(height: 6),
                      _PickerButton(
                        icon: Icons.calendar_today_outlined,
                        label: 'Lun, 15 Mar',
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label('Hora'),
                      const SizedBox(height: 6),
                      _PickerButton(
                        icon: Icons.access_time_outlined,
                        label: '09:00 AM',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Prioridad
            _Label('Prioridad'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _PriorityBtn(label: 'Baja',  index: 0, selected: _priority == 0, color: AppColors.success, onTap: () => setState(() => _priority = 0))),
                const SizedBox(width: 8),
                Expanded(child: _PriorityBtn(label: 'Media', index: 1, selected: _priority == 1, color: AppColors.warning, onTap: () => setState(() => _priority = 1))),
                const SizedBox(width: 8),
                Expanded(child: _PriorityBtn(label: 'Alta',  index: 2, selected: _priority == 2, color: AppColors.error,   onTap: () => setState(() => _priority = 2))),
              ],
            ),
            const SizedBox(height: 18),

            // Recordatorio
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SwitchListTile(
                value: _reminder,
                onChanged: (v) => setState(() => _reminder = v),
                activeColor: AppColors.primary,
                title: const Text('Recordatorio', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                secondary: const Icon(Icons.notifications_outlined, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 28),

            // Guardar
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Crear tarea'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text));
  }
}

class _PickerButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _PickerButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.text)),
        ],
      ),
    );
  }
}

class _PriorityBtn extends StatelessWidget {
  final String label;
  final int index;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _PriorityBtn({required this.label, required this.index, required this.selected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.1) : AppColors.surface,
          border: Border.all(color: selected ? color : AppColors.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? color : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
