import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/features/doctor/waitinglist/controller/waiting_list_logic.dart';

void main() => runApp(const WaitingListApp());

class WaitingListApp extends StatelessWidget {
  const WaitingListApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(scaffoldBackgroundColor: AppColors.bg, fontFamily: 'Roboto'),
    home: const WaitingListScreen(),
  );
}

class AppColors {
  AppColors._();
  static const bg = Color(0xFFF5F6FA);
  static const surface       = Color(0xFF152262);
  static const card = Colors.white;
  static const primary       = Color(0xFF2948CC);
  static const primaryLight  = Color(0xFF3D5BF0);
  static const notified      = Color(0xFF00C48C);
  static const waiting       = Color(0xFFFF8800);
  static const textPrimary   = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFAAB4D4);
  static const divider       = Color(0xFF243080);
  static const danger        = Color(0xFFE53935);
static const infoBg = Color(0xFFF3F4F6);
static const textDark = Color(0xFF1C1C3A);

}

class WaitingListScreen extends StatefulWidget {
  const WaitingListScreen({super.key});
  @override
  State<WaitingListScreen> createState() => _WaitingListScreenState();
}

class _WaitingListScreenState extends State<WaitingListScreen> {
  late final WaitingListController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = WaitingListController(setState: setState);
    _ctrl.loadPatients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 16, 8),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: AppColors.primary, size: 20),
onPressed: () {
  if (GoRouter.of(context).canPop()) {
    context.pop();
  }
},                ),
                const Text('Waiting List',
                    style: TextStyle(color: AppColors.primary,
                        fontSize: 20, fontWeight: FontWeight.w700)),
              ]),
            ),

            // Info Banner
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                  color: AppColors.infoBg, borderRadius: BorderRadius.circular(10)),
              child: const Row(children: [
                Icon(Icons.info_outline_rounded, color: AppColors.primary,size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Patients are notified automatically when a slot becomes available.',
                    style: TextStyle(color:  AppColors.textDark, fontSize: 12),
                  ),
                ),
              ]),
            ),

            // Filter Chips
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(children: [
                _chip('All (${_ctrl.totalCount})', WaitingListFilter.all),
                const SizedBox(width: 8),
                _chip('Today', WaitingListFilter.today),
                const SizedBox(width: 8),
                _chip('This Week', WaitingListFilter.thisWeek),
              ]),
            ),

            // List
            Expanded(
              child: _ctrl.isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primaryLight))
                  : _ctrl.patients.isEmpty
                      ? const Center(child: Text('No patients found.',
                          style: TextStyle(color: AppColors.textSecondary)))
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                          itemCount: _ctrl.patients.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (_, i) {
                            final p = _ctrl.patients[i];
                            return _PatientCard(
                              patient: p,
                              onBook: () => _ctrl.bookPatient(
  context,
  p.id!,
),

onRemove: () => _ctrl.removePatient(
  context,
  p.id!,
),
                            );
                          },
                        ),
            ),

            // Notify All
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              decoration: const BoxDecoration(
                color: AppColors.bg,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: ElevatedButton.icon(
                onPressed: _ctrl.isNotifyingAll
    ? null
    : () => _ctrl.notifyAllPatients(context),
                icon: _ctrl.isNotifyingAll
                    ? const SizedBox(width: 18, height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.send_outlined, size: 18),
                label: Text(
                  _ctrl.isNotifyingAll ? 'Notifying...' : 'Notify All Waiting Patients',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.surface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  minimumSize: const Size(double.infinity, 52),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, WaitingListFilter filter) {
    final active = _ctrl.activeFilter == filter;
    return GestureDetector(
      onTap: () => _ctrl.setFilter(filter),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.white,      
        borderRadius: BorderRadius.circular(20),
border: Border.all(
  color: const Color(0xFFE5E7EB),
),
        ),
        child: Text(label,
          style: TextStyle(
            color: active ?  Colors.white : AppColors.textDark,
            fontSize: 13,
            fontWeight: active ? FontWeight.w600 : FontWeight.w500,
          )),
      ),
    );
  }
}

class _PatientCard extends StatelessWidget {
  const _PatientCard({required this.patient, required this.onBook, required this.onRemove});
  final WaitingPatient patient;
  final VoidCallback onBook;
  final VoidCallback onRemove;

  static const _months = ['','Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  String _fmt(DateTime d) => '${_months[d.month]} ${d.day}, ${d.year}';

  @override
  Widget build(BuildContext context) {
    final isNotified = patient.status == PatientStatus.notified;
    final statusColor = isNotified ? AppColors.notified : AppColors.waiting;

    return Container(
  decoration: BoxDecoration(
    color: AppColors.card,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: AppColors.divider),

    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 2),
      ),
    ],
  ),
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text('#${patient.id.toString().padLeft(2, '0')}',
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(patient.name,
              style: const TextStyle(color: AppColors.textDark,fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text('Joined ${_fmt(patient.joinedDate)}',
              style: const TextStyle(color: AppColors.textDark, fontSize: 12)),
          ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: statusColor.withOpacity(0.5)),
            ),
            child: Text(isNotified ? 'NOTIFIED' : 'WAITING',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                  letterSpacing: 0.5, color: statusColor)),
          ),
        ]),

        const SizedBox(height: 10),

        Row(children: [
          const Icon(Icons.calendar_today_outlined, color:  AppColors.textDark, size: 14),
          const SizedBox(width: 4),
          Text(_fmt(patient.appointmentDate),
            style: const TextStyle(color:  AppColors.textDark, fontSize: 12)),
          const SizedBox(width: 16),
          const Icon(Icons.access_time_rounded, color:    AppColors.textDark,size: 14),
          const SizedBox(width: 4),
          Text(patient.appointmentTime,
            style: const TextStyle(color:     AppColors.textDark, fontSize: 12)),
        ]),

        const SizedBox(height: 12),

        Row(children: [
           Flexible(
            flex: 4,

            child: ElevatedButton(
              onPressed: onBook,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(vertical: 11),
              ),
              child: const Text('Book Now',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            flex: 5,

            child: OutlinedButton(
              onPressed: onRemove,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.danger,
                side: const BorderSide(color: AppColors.danger, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(vertical: 11),
              ),
              child: const Text('Remove',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ]),
    );
  }
}
