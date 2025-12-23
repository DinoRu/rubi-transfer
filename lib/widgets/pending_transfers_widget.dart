// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../core/theme/app_theme.dart';
// import '../../../data/models/transfer_model.dart';
// import '../../../data/services/transfer_service.dart';
// import 'package:intl/intl.dart';

// import '../presentation/pages/transfer/pending_transfers_screen.dart';

// class PendingTransfersBanner extends StatefulWidget {
//   const PendingTransfersBanner({super.key});

//   @override
//   State<PendingTransfersBanner> createState() => _PendingTransfersBannerState();
// }

// class _PendingTransfersBannerState extends State<PendingTransfersBanner> {
//   int _pendingCount = 0;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadPendingCount();
//   }

//   Future<void> _loadPendingCount() async {
//     try {
//       final transferService = await TransferService.getInstance();
//       final pending = await transferService.getAwaitingPayment();

//       if (mounted) {
//         setState(() {
//           _pendingCount = pending.length;
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       print('Erreur chargement transferts en attente: $e');
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   void _navigateToPendingTransfers() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => const PendingTransfersScreen()),
//     ).then((_) {
//       // Recharger le count après retour
//       _loadPendingCount();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Ne rien afficher si pas de transferts en attente
//     if (_isLoading || _pendingCount == 0) {
//       return const SizedBox.shrink();
//     }

//     return GestureDetector(
//       onTap: _navigateToPendingTransfers,
//       child: Container(
//         margin: EdgeInsets.only(bottom: 24.h),
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               AppTheme.warningColor.withOpacity(0.15),
//               AppTheme.warningColor.withOpacity(0.05),
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(16.r),
//           border: Border.all(
//             color: AppTheme.warningColor.withOpacity(0.3),
//             width: 2,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               padding: EdgeInsets.all(12.w),
//               decoration: BoxDecoration(
//                 color: AppTheme.warningColor.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//               child: Icon(
//                 Icons.pending_actions_rounded,
//                 color: AppTheme.warningColor,
//                 size: 28.sp,
//               ),
//             ),
//             SizedBox(width: 16.w),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     '$_pendingCount transfert${_pendingCount > 1 ? 's' : ''} en attente',
//                     style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: AppTheme.warningColor,
//                     ),
//                   ),
//                   SizedBox(height: 4.h),
//                   Text(
//                     'Cliquez pour confirmer votre${_pendingCount > 1 ? 's' : ''} paiement${_pendingCount > 1 ? 's' : ''}',
//                     style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                       color: AppTheme.textSecondaryColor,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(
//               Icons.arrow_forward_ios_rounded,
//               color: AppTheme.warningColor,
//               size: 20.sp,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// Widget compact pour afficher dans la navigation ou ailleurs
// class PendingTransfersBadge extends StatefulWidget {
//   const PendingTransfersBadge({super.key});

//   @override
//   State<PendingTransfersBadge> createState() => _PendingTransfersBadgeState();
// }

// class _PendingTransfersBadgeState extends State<PendingTransfersBadge> {
//   int _pendingCount = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadPendingCount();
//   }

//   Future<void> _loadPendingCount() async {
//     try {
//       final transferService = await TransferService.getInstance();
//       final pending = await transferService.getAwaitingPayment();

//       if (mounted) {
//         setState(() {
//           _pendingCount = pending.length;
//         });
//       }
//     } catch (e) {
//       print('Erreur: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_pendingCount == 0) {
//       return const SizedBox.shrink();
//     }

//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
//       decoration: BoxDecoration(
//         color: AppTheme.warningColor,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Text(
//         '$_pendingCount',
//         style: TextStyle(
//           fontSize: 12.sp,
//           fontWeight: FontWeight.w700,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
// }

// /// Carte compacte pour afficher le dernier transfert en attente
// class LastPendingTransferCard extends StatefulWidget {
//   const LastPendingTransferCard({super.key});

//   @override
//   State<LastPendingTransferCard> createState() =>
//       _LastPendingTransferCardState();
// }

// class _LastPendingTransferCardState extends State<LastPendingTransferCard> {
//   Transfer? _lastPending;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadLastPending();
//   }

//   Future<void> _loadLastPending() async {
//     try {
//       final transferService = await TransferService.getInstance();
//       final pending = await transferService.getAwaitingPayment();

//       if (mounted) {
//         setState(() {
//           _lastPending = pending.isNotEmpty ? pending.first : null;
//           _isLoading = false;
//         });
//       }
//     } catch (e) {
//       print('Erreur: $e');
//       if (mounted) {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   void _navigateToPendingTransfers() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => const PendingTransfersScreen()),
//     ).then((_) => _loadLastPending());
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_isLoading || _lastPending == null) {
//       return const SizedBox.shrink();
//     }

//     final formatter = NumberFormat.currency(
//       symbol: '',
//       decimalDigits: 0,
//       locale: 'ru_RU',
//     );

//     return GestureDetector(
//       onTap: _navigateToPendingTransfers,
//       child: Container(
//         margin: EdgeInsets.only(bottom: 24.h),
//         padding: EdgeInsets.all(16.w),
//         decoration: BoxDecoration(
//           color: AppTheme.warningColor.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(16.r),
//           border: Border.all(
//             color: AppTheme.warningColor.withOpacity(0.3),
//             width: 2,
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Icon(
//                   Icons.pending_actions_rounded,
//                   color: AppTheme.warningColor,
//                   size: 20.sp,
//                 ),
//                 SizedBox(width: 8.w),
//                 Text(
//                   'Transfert en attente',
//                   style: Theme.of(context).textTheme.titleSmall?.copyWith(
//                     fontWeight: FontWeight.w700,
//                     color: AppTheme.warningColor,
//                   ),
//                 ),
//                 const Spacer(),
//                 Icon(
//                   Icons.arrow_forward_ios_rounded,
//                   color: AppTheme.warningColor,
//                   size: 16.sp,
//                 ),
//               ],
//             ),
//             SizedBox(height: 12.h),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         _lastPending!.recipientName,
//                         style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                           fontWeight: FontWeight.w600,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       SizedBox(height: 4.h),
//                       Text(
//                         'ID: ${_lastPending!.id}',
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                           color: AppTheme.textSecondaryColor,
//                           fontFamily: 'monospace',
//                           fontSize: 11.sp,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(width: 12.w),
//                 Text(
//                   '${formatter.format(_lastPending!.totalAmount)} ${_lastPending!.sendCurrency}',
//                   style: Theme.of(context).textTheme.titleSmall?.copyWith(
//                     fontWeight: FontWeight.w900,
//                     color: AppTheme.warningColor,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
