import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/order_model.dart';
import 'package:coffee_shop_applications/views/widgets/order_checkout_bar.dart';
import 'package:coffee_shop_applications/views/widgets/order_item_tile.dart';
import 'package:coffee_shop_applications/views/widgets/order_widgets.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shows the current cart and order payment details.
class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  OrderType _orderType = OrderType.deliver;
  String _address = 'Jl. Kpg Sutoyo';
  final String _addressDetails = 'Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.';
  String? _note;
  String _paymentMethod = 'Cash/Wallet';

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoffeeController>();
    final deliveryFee = _orderType == OrderType.deliver ? 1.0 : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: Column(
          children: [
            OrderHeader(
              onBack: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/home');
                }
              },
            ),
            Expanded(
              child: Obx(() {
                if (controller.cartItems.isEmpty) {
                  return EmptyOrderState(onBrowse: () => context.go('/home'));
                }

                final subtotal = _calculateSubtotal(controller.cartItems);

                return ListView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  children: [
                    OrderTypeSelector(
                      selectedType: _orderType,
                      onChanged: (type) {
                        setState(() => _orderType = type);
                      },
                    ),
                    const SizedBox(height: 24),
                    OrderAddressSection(
                      title: _orderType == OrderType.deliver
                          ? 'Delivery Address'
                          : 'Pickup Location',
                      address: _address,
                      details: _addressDetails,
                      note: _note,
                      onEditAddress: _editAddress,
                      onAddNote: _editNote,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: Color(0xffE3E3E3),
                      ),
                    ),
                    for (final item in controller.cartItems) ...[
                      OrderItemTile(
                        item: item,
                        onIncrease: () => controller.addToCart(item.coffee),
                        onDecrease: () =>
                            controller.decreaseCartQuantity(item.coffee),
                      ),
                      const Divider(height: 1, color: Color(0xffF5F0ED)),
                    ],
                    const SizedBox(height: 20),
                    const OrderDiscountCard(),
                    const SizedBox(height: 28),
                    OrderPaymentSummary(
                      subtotal: subtotal,
                      deliveryFee: deliveryFee,
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const SizedBox.shrink();
        }

        final total = _calculateSubtotal(controller.cartItems) + deliveryFee;
        return OrderCheckoutBar(
          total: total,
          paymentMethod: _paymentMethod,
          onSelectPayment: _selectPaymentMethod,
          onOrder: _submitOrder,
        );
      }),
    );
  }

  double _calculateSubtotal(Iterable<OrderItemModel> items) {
    return items.fold(
      0,
      (total, item) =>
          total + (double.parse(item.coffee.price) * item.quantity),
    );
  }

  Future<void> _editAddress() async {
    final street = await _showTextInputDialog(
      title: 'Edit Address',
      initialValue: _address,
      hintText: 'Street address',
    );
    if (street == null || street.isEmpty || !mounted) return;

    setState(() => _address = street);
  }

  Future<void> _editNote() async {
    final note = await _showTextInputDialog(
      title: 'Add Note',
      initialValue: _note ?? '',
      hintText: 'Add a note for your order',
    );
    if (note == null || !mounted) return;

    setState(() => _note = note.isEmpty ? null : note);
  }

  Future<String?> _showTextInputDialog({
    required String title,
    required String initialValue,
    required String hintText,
  }) async {
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => OrderTextInputDialog(
        title: title,
        initialValue: initialValue,
        hintText: hintText,
      ),
    );
  }

  Future<void> _selectPaymentMethod() async {
    final method = await showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final method in ['Cash/Wallet', 'Cash', 'Wallet'])
              ListTile(
                title: Text(method),
                trailing: method == _paymentMethod
                    ? const Icon(Icons.check, color: Color(0xffC67C4E))
                    : null,
                onTap: () => Navigator.pop(sheetContext, method),
              ),
          ],
        ),
      ),
    );
    if (method == null || !mounted) return;

    setState(() => _paymentMethod = method);
  }

  void _submitOrder() {
    final controller = Get.find<CoffeeController>();
    if (controller.cartItems.isEmpty) return;

    controller.addOrderConfirmedNotification();
    controller.clearCart();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Order placed successfully')));
    context.go('/home');
  }
}
