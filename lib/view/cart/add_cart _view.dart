// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shopping_cart/constants/style.dart';

// import '../../model/cart_item_detail.dart';
// import '../../model/delivery_options.dart';
// import '../../provider/cart/add_cart_provider.dart';

// class AddCartView extends ConsumerWidget {
//   final CartItemDetail cartItemDetail;
//   const AddCartView({super.key, required this.cartItemDetail});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final _formKey = GlobalKey<FormState>();

//     return Scaffold(
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Text(
//                 "STEP 1",
//                 style: AppTextStyles.textStyle_400_14_roboto.copyWith(
//                   fontSize: 11,
//                 ),
//               ),
//               Text(
//                 "Shipping",
//                 style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 20),
//               ),
//               RequiredLabel("First name"),
//               TextFormField(),
//               RequiredLabel("Last name"),
//               TextFormField(),
//               RequiredLabel("Country"),
//               TextFormField(),
//               RequiredLabel("Street Name"),
//               TextFormField(),
//               RequiredLabel("City"),
//               TextFormField(),
//               RequiredLabel("State/Provice"),
//               TextFormField(),
//               RequiredLabel("Zip Code"),
//               TextFormField(),
//               RequiredLabel("Phone Number"),
//               Text("Shipping Method"),
//               Consumer(
//                 builder: (context, ref, _) {
//                   final selectedIndex = ref.watch(selectedDeliveryProvider);
//                   final viewModel = ref.read(selectedDeliveryProvider.notifier);

//                   return ListView.builder(
//                     shrinkWrap: true,
//                     physics: NeverScrollableScrollPhysics(),
//                     itemCount: deliveryOptions.length,
//                     itemBuilder: (context, index) {
//                       final option = deliveryOptions[index];
//                       return RadioListTile<int>(
//                         value: index,
//                         groupValue: selectedIndex,
//                         onChanged: viewModel.select,
//                         title: Row(
//                           children: [
//                             Text(
//                               option.price,
//                               style: AppTextStyles.textStyle_600_14,
//                             ),
//                             SizedBox(width: 10),
//                             Text(
//                               option.deliveryWindow,
//                               style: AppTextStyles.textStyle_400_14_roboto,
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class RequiredLabel extends StatelessWidget {
//   final String label;

//   const RequiredLabel(this.label, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     return RichText(
//       text: TextSpan(
//         text: label,
//         style: Theme.of(context).textTheme.bodyMedium,
//         children: const [
//           TextSpan(
//             text: ' *',
//             style: TextStyle(color: Colors.red),
//           ),
//         ],
//       ),
//     );
//   }
// }

// final deliveryOptions = [
//   DeliveryOption(
//     price: 'Free',
//     deliveryWindow: 'Delivery from 3 to 7 business days',
//   ),
//   DeliveryOption(
//     price: '9.90',
//     deliveryWindow: 'Delivery from 4 to 6 business days',
//   ),
//   DeliveryOption(
//     price: '9.90',
//     deliveryWindow: 'Delivery from 2 to 3 business days',
//   ),
// ];
 