import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopping_cart/constants/color.dart';
import 'package:shopping_cart/utils/validator.dart';
import 'package:shopping_cart/view/cart/widget/bottomsheet.dart';
import 'package:shopping_cart/view/checkOut/widget/payment.dart';
import 'package:shopping_cart/widget/app_svg.dart';
import 'package:shopping_cart/widget/iconstepper.dart';

import '../../constants/style.dart';
import '../../model/cart_item_detail.dart';
import '../../model/delivery_options.dart';
import '../../provider/cart/add_cart_provider.dart';
import '../../provider/checkOut/check_out_view_provider.dart';

class CheckOutView extends ConsumerWidget {
   final CartItemDetail itemDetail;
  const CheckOutView(this.itemDetail, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _formKey = GlobalKey<FormState>();

    final currentStep = ref.watch(currentStepProvider);
    final stepController = ref.read(currentStepProvider.notifier);
    // Function to move to next step
    void goToNextStep(WidgetRef ref) {
       final currentStep = ref.read(currentStepProvider);

      if (currentStep < 2) {
        // 2 is the maximum step index (0, 1, 2)
        ref.read(currentStepProvider.notifier).state = currentStep + 1;

      } else {
        // All steps completed, place order or show success
        print('All steps completed!');
      }
    }

    // Function to go back to previous step
    void goToPreviousStep() {
      if (currentStep > 0) {
        stepController.state = currentStep - 1;
      } else {
        Navigator.pop(context); // Exit if on first step
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text("Check Out")),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconStepper(
                  currentStep: 3,
                  icons: [
                    Icons.location_city,
                    Icons.card_membership,
                    Icons.check,
                  ],
                ),
                getStepContent(currentStep, context, _formKey,  () => goToNextStep(ref),ref,itemDetail),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTextFormField extends StatelessWidget {
  final String? hint;
  final String? Function(String?) validator;

  const CustomTextFormField({super.key, this.hint, required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        hintText: hint,
      ),
      validator: validator,
    );
  }
}

class RequiredLabel extends StatelessWidget {
  final String label;

  const RequiredLabel(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: label,
        style: Theme.of(context).textTheme.bodyMedium,
        children: const [
          TextSpan(
            text: ' *',
            style: TextStyle(color: Colors.green),
          ),
        ],
      ),
    );
  }
}

final deliveryOptions = [
  DeliveryOption(
    price: 'Free',
    delivery: 'Delivery from 3 to 7 business days',
    deliveryPlace: 'Delivery to home',
  ),
  DeliveryOption(
    price: '9.90',
    delivery: 'Delivery from 4 to 6 business days',
    deliveryPlace: 'Delivery to home',
  ),
  DeliveryOption(
    price: '9.90',
    delivery: 'Delivery from 2 to 3 business days',
    deliveryPlace: 'Fast Delivery',
  ),
];
Widget getStepContent(
  int currentStep,
  BuildContext context,
  GlobalKey<FormState> formKey,
  VoidCallback onNextStep,
  WidgetRef ref,CartItemDetail item
) {
  
  switch (currentStep) {
    case 0:
      return Column(
       
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            "STEP 1",
            style: AppTextStyles.textStyle_400_14_roboto.copyWith(fontSize: 11),
          ),
          Text(
            "Shipping",
            style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 20),
          ),
          SizedBox(height: 20),
          RequiredLabel("First name"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("Last name"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("Country"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("Street Name"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("City"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("State/Provice"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("Zip Code"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 10),
          RequiredLabel("Phone Number"),
          CustomTextFormField(
            validator: (value) =>
                Validators.required(value, fieldName: 'Username'),
          ),
          SizedBox(height: 20),
          Text(
            "Shipping Method",
            style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 16),
          ),
          SizedBox(height: 12),
          Consumer(
            builder: (context, ref, _) {
              final selectedIndex = ref.watch(selectedDeliveryProvider);
              final viewModel = ref.read(selectedDeliveryProvider.notifier);

              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: deliveryOptions.length,
                itemBuilder: (context, index) {
                  final option = deliveryOptions[index];
                  final isSelected = index == selectedIndex;

                  return Container(
                    decoration: BoxDecoration(
                      border: isSelected
                          ? const Border(
                              top: BorderSide(color: Colors.grey, width: 1),
                              bottom: BorderSide(color: Colors.grey, width: 1),
                            )
                          : null,
                      color: isSelected ? Colors.grey.shade200 : Colors.white,
                    ),

                    child: RadioListTile<int>(
                      value: index,
                      groupValue: selectedIndex,
                      onChanged: viewModel.select,
                      title: Row(
                        children: [
                          Text(
                            option.price,
                            style: AppTextStyles.textStyle_600_14,
                          ),
                          SizedBox(width: 10),
                          Text(
                            option.deliveryPlace,
                            style: AppTextStyles.textStyle_400_14_roboto,
                          ),
                        ],
                      ),
                      subtitle: Text(option.delivery),
                      activeColor: Colors.green,
                    ),
                  );
                },
              );
            },
          ),
          SizedBox(height: 16),
          Text(
            "Coupon Code",
            style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 16),
          ),
          SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: grey1Color,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Have a code? type it here...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Validate",
                      style: AppTextStyles.textStyle_500_14.copyWith(
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            "Billing Address",
            style: AppTextStyles.textStyle_600_14.copyWith(fontSize: 16),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Checkbox(value: true, onChanged: (value) {}),
              Text("copy address data from shipping"),
            ],
          ),
          SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              if (formKey.currentState!.validate()) {
                 onNextStep();

              } else {
                print('Form has errors');
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.black,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    "Continue to Payment ",
                    style: AppTextStyles.textStyle_400_14_roboto.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
        ],
      );
    case 1:
     WidgetsBinding.instance.addPostFrameCallback((_) {
    final hasShown = ref.read(priceSheetShownProvider);
    if (!hasShown) {
      CartItemBottomSheet(item:item,onProceed:(){},);
      ref.read(priceSheetShownProvider.notifier).state = true;
    }
  });
      return Payment(item);
case 2:
     return Column(
      children: [
        Text("Order Completed"),
        Text("Thank you for your purchase \n You can view your order in 'My Orders' \n section"),
                  GestureDetector(
            onTap: (){},
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: blackColor
               // color: isButtonEnabled ? Colors.black : grey1Color,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    "Continue Shipping",
                    style: AppTextStyles.textStyle_400_14_roboto.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
     
      ],
     );
    default:
      return Center(child: Text('Unknown Step'));
  }
}
   
final List<String> iconNames = ['ic_money.svg', 'ic_credit_card.svg', 'ic_dot.svg'];
final List<String> iconString = ["cash","creditcard",];

final List<String> paymentIcons = [
  'ic_paypal.svg',
  'ic_visa_logo.svg',
  'ic_mastercard.svg',
  'ic_alipay.svg',
  'ic_amex.svg',
];

// Column(
//   children: [
//     IconStepper(...),
//     SizedBox(height: 10),
//     getStepContent(),
//   ],
// )
// IconStepper(
//   activeStep: currentStep,
//   icons: [
//     Icon(Icons.location_city),
//     Icon(Icons.card_membership),
//     Icon(Icons.check),
//   ],
//   onStepReached: (index) {
//     setState(() {
//       currentStep = index;
//     });
//   },
// ),
// Widget getStepContent() {
//   switch (currentStep) {
//     case 0:
//       return ShippingForm(formKey: _formKey); // your full shipping form
//     case 1:
//       return PaymentForm(); // payment screen widget
//     case 2:
//       return OrderConfirmation(); // final screen
//     default:
//       return SizedBox.shrink();
//   }
// }
