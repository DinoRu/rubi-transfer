// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:rubbi_transfer_app/core/navigation/transfer_flow_args.dart';
// import '../../../core/data/country_data.dart';
// import '../../../data/models/transfer_model.dart';
// import '../../../data/services/transfer_service.dart';
// import 'confirmation_transfer_screen.dart';

// class PendingTransfersScreen extends StatefulWidget {
//   const PendingTransfersScreen({super.key});

//   @override
//   State<PendingTransfersScreen> createState() => _PendingTransfersScreenState();
// }

// class _PendingTransfersScreenState extends State<PendingTransfersScreen> {
//   bool _isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     _loadPendingTransfers();
//   }

//   void _loadPendingTransfers() {
//     setState(() {
//       _pendingTransfersFuture = _fetchPendingTransfers();
//     });
//   }

//   Future<List<Transfer>> _fetchPendingTransfers() async {
//     final transferService = await TransferService.getInstance();
//     return transferService.getAwaitingPayment();
//   }

//   Future<void> _refreshTransfers() async {
//     setState(() {
//       _isLoading = true;
//     });
//     _loadPendingTransfers();
//     setState(() {
//       _isLoading = false;
//     });
//   }

//   Future<void> _resumeTransfer(Transfer transfer) async {
//     final country = CountryData.getCountryByCode(transfer.recipientCountryCode);
//     final recipientMethod = CountryData.getMethodById(
//       transfer.recipientMethodId,
//     );
//     final senderMethod = CountryData.getMethodById(transfer.senderMethodId);

//     if (country == null || recipientMethod == null || senderMethod == null) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: const Text('Erreur: Données introuvables'),
//             backgroundColor: Theme.of(context).colorScheme.error,
//           ),
//         );
//       }
//       return;
//     }

//     final data = TransferConfirmation(
//       sendAmount: transfer.sendAmount,
//       totalAmount: transfer.totalAmount,
//       sendCurrency: transfer.sendCurrency,
//       receiveAmount: transfer.receiveAmount,
//       receiveCurrency: transfer.receiveCurrency,
//       recipientCountry: transfer.cou,
//       recipientName: transfer.recipientName,
//       recipientPhone: transfer.recipientPhone,
//       recipientMethod: transfer.recipientMethod,
//       senderMethod: transfer.senderMethod,
//       exchangeRate: transfer.exchangeRate,
//       fees: transfer.fees,
//       paymentAccount: transfer.paymentAccount,
//     );

//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ConfirmationScreen(transfer: data),
//       ),
//     );

//     if (result == true && mounted) {
//       _refreshTransfers();
//     }
//   }

//   Future<void> _deleteTransfer(Transfer transfer) async {
//     final confirm = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Supprimer le transfert ?'),
//         content: const Text('Cette action ne peut pas être annulée.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text('Annuler'),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             style: TextButton.styleFrom(
//               foregroundColor: Theme.of(context).colorScheme.error,
//             ),
//             child: const Text('Supprimer'),
//           ),
//         ],
//       ),
//     );

//     if (confirm == true) {
//       try {
//         final transferService = await TransferService.getInstance();
//         await transferService.deleteTransfer(transfer.id);

//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: const Text('Transfert supprimé'),
//               backgroundColor: Theme.of(context).colorScheme.primary,
//             ),
//           );
//           _refreshTransfers();
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text('Erreur: $e'),
//               backgroundColor: Theme.of(context).colorScheme.error,
//             ),
//           );
//         }
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final textTheme = theme.textTheme;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('En attente'),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh, color: colorScheme.primary),
//             onPressed: _refreshTransfers,
//           ),
//         ],
//       ),
//       body: FutureBuilder<List<Transfer>>(
//         future: _pendingTransfersFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(color: colorScheme.primary),
//                   SizedBox(height: 16.h),
//                   Text(
//                     'Chargement...',
//                     style: textTheme.bodyMedium?.copyWith(
//                       color: colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           if (snapshot.hasError) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.warning_amber_rounded,
//                     size: 48.sp,
//                     color: colorScheme.error,
//                   ),
//                   SizedBox(height: 16.h),
//                   Text('Impossible de charger', style: textTheme.bodyLarge),
//                   SizedBox(height: 8.h),
//                   TextButton(
//                     onPressed: _refreshTransfers,
//                     child: const Text('Réessayer'),
//                   ),
//                 ],
//               ),
//             );
//           }

//           final transfers = snapshot.data ?? [];

//           if (transfers.isEmpty) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 120.w,
//                     height: 120.w,
//                     decoration: BoxDecoration(
//                       color: colorScheme.surfaceContainerHighest,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(
//                       Icons.check_circle_outline_rounded,
//                       size: 48.sp,
//                       color: colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                   SizedBox(height: 24.h),
//                   Text(
//                     'Aucun transfert en attente',
//                     style: textTheme.titleMedium?.copyWith(
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   SizedBox(height: 8.h),
//                   Text(
//                     'Tous les transferts sont confirmés',
//                     style: textTheme.bodyMedium?.copyWith(
//                       color: colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           return Column(
//             children: [
//               // Header avec compteur
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//                 color: colorScheme.primaryContainer,
//                 child: Row(
//                   children: [
//                     Icon(
//                       Icons.schedule_rounded,
//                       size: 18.sp,
//                       color: colorScheme.onPrimaryContainer,
//                     ),
//                     SizedBox(width: 8.w),
//                     Text(
//                       '${transfers.length} transfert${transfers.length > 1 ? 's' : ''} en attente',
//                       style: textTheme.bodyMedium?.copyWith(
//                         color: colorScheme.onPrimaryContainer,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: RefreshIndicator(
//                   onRefresh: _refreshTransfers,
//                   child: ListView.separated(
//                     padding: EdgeInsets.all(16.w),
//                     itemCount: transfers.length,
//                     separatorBuilder: (context, index) =>
//                         SizedBox(height: 12.h),
//                     itemBuilder: (context, index) {
//                       return PendingTransferCard(
//                         transfer: transfers[index],
//                         onResume: () => _resumeTransfer(transfers[index]),
//                         onDelete: () => _deleteTransfer(transfers[index]),
//                       );
//                     },
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

// class PendingTransferCard extends StatelessWidget {
//   final Transfer transfer;
//   final VoidCallback onResume;
//   final VoidCallback onDelete;

//   const PendingTransferCard({
//     super.key,
//     required this.transfer,
//     required this.onResume,
//     required this.onDelete,
//   });

//   void _showDeleteDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Supprimer le transfert ?'),
//         content: const Text('Cette action est irréversible.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Annuler'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               onDelete();
//             },
//             style: TextButton.styleFrom(
//               foregroundColor: Theme.of(context).colorScheme.error,
//             ),
//             child: const Text('Supprimer'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//     final textTheme = theme.textTheme;

//     final dateFormat = DateFormat('dd MMM HH:mm', 'fr_FR');
//     final formatter = NumberFormat.currency(
//       symbol: '',
//       decimalDigits: 0,
//       locale: 'ru_RU',
//     );
//     final country = CountryData.getCountryByCode(transfer.recipientCountryCode);

//     return GestureDetector(
//       onLongPress: () => _showDeleteDialog(context),
//       onTap: onResume,
//       child: Card(
//         elevation: 0,
//         margin: EdgeInsets.zero,
//         child: Padding(
//           padding: EdgeInsets.all(16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // En-tête avec statut
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 8.w,
//                       vertical: 4.h,
//                     ),
//                     decoration: BoxDecoration(
//                       color: colorScheme.primaryContainer,
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons.schedule_rounded,
//                           size: 14.sp,
//                           color: colorScheme.onPrimaryContainer,
//                         ),
//                         SizedBox(width: 4.w),
//                         Text(
//                           'En attente de paiement',
//                           style: textTheme.labelSmall?.copyWith(
//                             color: colorScheme.onPrimaryContainer,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Text(
//                     dateFormat.format(transfer.createdAt),
//                     style: textTheme.bodySmall?.copyWith(
//                       color: colorScheme.onSurfaceVariant,
//                     ),
//                   ),
//                 ],
//               ),

//               SizedBox(height: 12.h),

//               // Informations principales
//               Row(
//                 children: [
//                   // Avatar du destinataire
//                   CircleAvatar(
//                     radius: 20.r,
//                     backgroundColor: colorScheme.primary.withOpacity(0.1),
//                     child: Text(
//                       transfer.recipientName.substring(0, 1).toUpperCase(),
//                       style: TextStyle(
//                         color: colorScheme.primary,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 14.sp,
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 12.w),

//                   // Informations du destinataire
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           transfer.recipientName,
//                           style: textTheme.bodyLarge?.copyWith(
//                             fontWeight: FontWeight.w600,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         SizedBox(height: 2.h),
//                         Text(
//                           country?.nameFr ?? 'Pays inconnu',
//                           style: textTheme.bodySmall?.copyWith(
//                             color: colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                         SizedBox(height: 2.h),
//                         Text(
//                           transfer.recipientPhone,
//                           style: textTheme.bodySmall?.copyWith(
//                             color: colorScheme.onSurfaceVariant,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Montant
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text(
//                         '${formatter.format(transfer.sendAmount)} ${transfer.sendCurrency}',
//                         style: textTheme.bodyLarge?.copyWith(
//                           fontWeight: FontWeight.w700,
//                           color: colorScheme.primary,
//                         ),
//                       ),
//                       SizedBox(height: 2.h),
//                       Text(
//                         '→ ${formatter.format(transfer.receiveAmount)} ${transfer.receiveCurrency}',
//                         style: textTheme.bodySmall?.copyWith(
//                           color: colorScheme.onSurfaceVariant,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),

//               SizedBox(height: 12.h),

//               // Footer avec actions
//               Row(
//                 children: [
//                   // Indicateur de long press
//                   Expanded(
//                     child: Text(
//                       'Appuyez longuement pour supprimer',
//                       style: textTheme.labelSmall?.copyWith(
//                         color: colorScheme.onSurfaceVariant,
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
