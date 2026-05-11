import 'package:flutter/material.dart';
import 'package:razorpay_web/razorpay_web.dart';

class PaymentPage extends StatefulWidget {
  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handleSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handleError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleWallet);
  }

  void openCheckout() {
    var options = {
      "key": "rzp_test_Sm6p7ulpA7MLAf", // ✅ correct
      "amount": 3000, // must match backend
      "order_id": "order_SmAIbEozJVdd35", // ✅ pass order id here
      "name": "Empowered Academy",
      "description": "RedCross Academy",
      "prefill": {"contact": "9999999999", "email": "test@gmail.com"},
      "theme": {"color": "#010029"},
    };

    try {
      _razorpay.open(options, context: context);
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  void _handleSuccess(PaymentSuccessResponse response) {
    debugPrint("Payment Success: ${response.paymentId}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment Success: ${response.paymentId}")),
    );
  }

  void _handleError(PaymentFailureResponse response) {
    debugPrint("Payment Failed: ${response.message}");

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Payment Failed")));
  }

  void _handleWallet(ExternalWalletResponse response) {
    debugPrint("External Wallet: ${response.walletName}");
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Razorpay Payment")),
      body: Center(
        child: ElevatedButton(
          onPressed: openCheckout,
          child: const Text("Pay ₹500"),
        ),
      ),
    );
  }
}
