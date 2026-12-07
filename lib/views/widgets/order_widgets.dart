import 'package:coffee_shop_applications/models/order_model.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:material_ui/material_ui.dart';

/// Collects order text input and returns the saved value.
class OrderTextInputDialog extends StatefulWidget {
  const OrderTextInputDialog({
    super.key,
    required this.title,
    required this.initialValue,
    required this.hintText,
  });

  final String title;
  final String initialValue;
  final String hintText;

  @override
  State<OrderTextInputDialog> createState() => _OrderTextInputDialogState();
}

class _OrderTextInputDialogState extends State<OrderTextInputDialog> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _textController,
        autofocus: true,
        decoration: InputDecoration(hintText: widget.hintText),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _textController.text.trim()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}

/// Displays the order title and a back action.
class OrderHeader extends StatelessWidget {
  const OrderHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            SizedBox(
              width: 48,
              child: IconButton(
                onPressed: onBack,
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Color(0xff2A2A2A),
                  size: 22,
                ),
              ),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'Order',
                  style: TextStyle(
                    color: Color(0xff2A2A2A),
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }
}

/// Lets the user choose delivery or pickup.
class OrderTypeSelector extends StatelessWidget {
  const OrderTypeSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  final OrderType selectedType;
  final ValueChanged<OrderType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xffEEEEEE),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (final type in OrderType.values)
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(type),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selectedType == type
                        ? AppColor.primaryColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    type.label,
                    style: TextStyle(
                      color: selectedType == type
                          ? Colors.white
                          : const Color(0xff2A2A2A),
                      fontSize: 16,
                      fontWeight: selectedType == type
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Displays the delivery address and related actions.
class OrderAddressSection extends StatelessWidget {
  const OrderAddressSection({
    super.key,
    required this.title,
    required this.address,
    required this.details,
    required this.note,
    required this.onEditAddress,
    required this.onAddNote,
  });

  final String title;
  final String address;
  final String details;
  final String? note;
  final VoidCallback onEditAddress;
  final VoidCallback onAddNote;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xff2A2A2A),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          address,
          style: const TextStyle(
            color: Color(0xff313131),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          details,
          style: const TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
        ),
        if (note != null) ...[
          const SizedBox(height: 8),
          Text(
            'Note: $note',
            style: const TextStyle(color: Color(0xffA2A2A2), fontSize: 13),
          ),
        ],
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _OutlineAction(
              icon: Icons.edit_outlined,
              label: 'Edit Address',
              onTap: onEditAddress,
            ),
            _OutlineAction(
              icon: Icons.sticky_note_2_outlined,
              label: note == null ? 'Add Note' : 'Edit Note',
              onTap: onAddNote,
            ),
          ],
        ),
      ],
    );
  }
}

class _OutlineAction extends StatelessWidget {
  const _OutlineAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xff313131),
        side: const BorderSide(color: Color(0xffA2A2A2)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        visualDensity: VisualDensity.compact,
        shape: const StadiumBorder(),
      ),
    );
  }
}

/// Shows the available discount information.
class OrderDiscountCard extends StatelessWidget {
  const OrderDiscountCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffEEEEEE)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.local_offer_outlined, color: AppColor.primaryColor),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              '1 Discount is Applied',
              style: TextStyle(
                color: Color(0xff313131),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Icon(Icons.chevron_right, color: Color(0xff313131), size: 24),
        ],
      ),
    );
  }
}

/// Breaks down the item subtotal and delivery fee.
class OrderPaymentSummary extends StatelessWidget {
  const OrderPaymentSummary({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
  });

  final double subtotal;
  final double deliveryFee;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment Summary',
          style: TextStyle(
            color: Color(0xff2A2A2A),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        _SummaryRow(label: 'Price', value: '\$ ${subtotal.toStringAsFixed(2)}'),
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Delivery Fee',
                style: TextStyle(color: Color(0xff313131), fontSize: 15),
              ),
            ),
            if (deliveryFee > 0) ...[
              const Text(
                '\$ 2.00',
                style: TextStyle(
                  color: Color(0xff313131),
                  fontSize: 14,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(width: 10),
            ],
            Text(
              '\$ ${deliveryFee.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Color(0xff2A2A2A),
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Color(0xff313131), fontSize: 15),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xff2A2A2A),
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

/// Shows a message and action when the cart is empty.
class EmptyOrderState extends StatelessWidget {
  const EmptyOrderState({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              color: AppColor.primaryColor,
              size: 56,
            ),
            const SizedBox(height: 16),
            const Text(
              'Your order is empty',
              style: TextStyle(
                color: Color(0xff2A2A2A),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add a coffee to see it here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: onBrowse,
              child: Text(
                'Browse coffees',
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
