import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/api_config.dart';
import '../models/item_model.dart';
import '../providers/item_provider.dart';
import '../providers/category_provider.dart';
import '../providers/supplier_provider.dart';
import 'barcode_scanner_screen.dart';

class EditItemScreen extends ConsumerStatefulWidget {
  final ItemModel item;

  const EditItemScreen({super.key, required this.item});

  @override
  ConsumerState<EditItemScreen> createState() => _EditItemScreenState();
}

class _EditItemScreenState extends ConsumerState<EditItemScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _skuController;
  late final TextEditingController _barcodeController;
  late final TextEditingController _reorderLevelController;
  late final TextEditingController _uomController;
  late final TextEditingController _purchasePriceController;
  late final TextEditingController _sellingPriceController;

  String? _selectedCategoryId;
  String? _selectedSupplierId;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.item.name);
    _skuController = TextEditingController(text: widget.item.sku);
    _barcodeController = TextEditingController(text: widget.item.barcode ?? '');
    _reorderLevelController =
        TextEditingController(text: widget.item.reorderLevel.toString());
    _uomController = TextEditingController(text: widget.item.uom);
    _purchasePriceController =
        TextEditingController(text: widget.item.purchasePrice.toString());
    _sellingPriceController =
        TextEditingController(text: widget.item.sellingPrice.toString());

    if (widget.item.categoryId != null) {
      _selectedCategoryId = widget.item.categoryId.toString();
    }
    if (widget.item.supplierId != null) {
      _selectedSupplierId = widget.item.supplierId.toString();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _barcodeController.dispose();
    _reorderLevelController.dispose();
    _uomController.dispose();
    _purchasePriceController.dispose();
    _sellingPriceController.dispose();
    super.dispose();
  }

  Future<void> _scanBarcode() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const BarcodeScannerScreen()),
    );
    if (result != null && result.isNotEmpty) {
      setState(() {
        _barcodeController.text = result;
      });
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (ApiConfig.useApiBackend && _selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final reorderLevel = double.tryParse(_reorderLevelController.text) ?? 0;
      final purchasePrice = double.tryParse(_purchasePriceController.text) ?? 0;
      final sellingPrice = double.tryParse(_sellingPriceController.text) ?? 0;

      final updatedItem = ItemModel(
        id: widget.item.id,
        sku: _skuController.text.trim(),
        name: _nameController.text.trim(),
        barcode: _barcodeController.text.trim().isEmpty
            ? null
            : _barcodeController.text.trim(),
        reorderLevel: reorderLevel,
        uom: _uomController.text.trim(),
        createdAt: widget.item.createdAt,
        categoryId: _selectedCategoryId != null
            ? int.tryParse(_selectedCategoryId!)
            : null,
        supplierId: _selectedSupplierId != null
            ? int.tryParse(_selectedSupplierId!)
            : null,
        purchasePrice: purchasePrice,
        sellingPrice: sellingPrice,
        currentStock: widget.item.currentStock,
      );

      if (ApiConfig.useApiBackend) {
        await ref
            .read(apiItemsControllerProvider.notifier)
            .updateItem(widget.item.id, updatedItem);
      } else {
        final itemService = ref.read(itemServiceProvider);
        await itemService.updateItem(widget.item.id, updatedItem);
      }

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update item: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Item'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Edit Item Details',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  prefixIcon: Icon(Icons.inventory_2),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _skuController,
                      decoration: const InputDecoration(
                        labelText: 'SKU',
                        prefixIcon: Icon(Icons.qr_code),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _uomController,
                      decoration: const InputDecoration(
                        labelText: 'Unit',
                        prefixIcon: Icon(Icons.straighten),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _barcodeController,
                decoration: InputDecoration(
                  labelText: 'Barcode (optional)',
                  prefixIcon: const Icon(Icons.document_scanner),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.qr_code_scanner),
                    onPressed: _scanBarcode,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Categories & Suppliers
              if (ApiConfig.useApiBackend) ...[
                Consumer(
                  builder: (context, ref, child) {
                    final categoriesAsync = ref.watch(apiCategoriesProvider);
                    return categoriesAsync.when(
                      data: (categories) => DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'Category',
                          prefixIcon: Icon(Icons.category),
                        ),
                        items: categories
                            .map((c) => DropdownMenuItem(
                                  value: c.id.toString(),
                                  child: Text(c.name),
                                ))
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _selectedCategoryId = val),
                        value: _selectedCategoryId,
                        validator: (val) =>
                            val == null ? 'Please select category' : null,
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (_, __) => const Text('Error loading categories'),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Consumer(
                  builder: (context, ref, child) {
                    final suppliersAsync = ref.watch(apiSuppliersProvider);
                    return suppliersAsync.when(
                      data: (suppliers) => DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'Supplier',
                          prefixIcon: Icon(Icons.local_shipping),
                        ),
                        items: suppliers
                            .map((s) => DropdownMenuItem(
                                  value: s.id.toString(),
                                  child: Text(s.name),
                                ))
                            .toList(),
                        onChanged: (val) =>
                            setState(() => _selectedSupplierId = val),
                        value: _selectedSupplierId,
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (_, __) => const Text('Error loading suppliers'),
                    );
                  },
                ),
                const SizedBox(height: 16),
              ],

              // Pricing
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _purchasePriceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Cost Price',
                        prefixIcon: Icon(Icons.money),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Required';
                        if (double.tryParse(value) == null) return 'Invalid';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _sellingPriceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Selling Price',
                        prefixIcon: Icon(Icons.sell),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Required';
                        if (double.tryParse(value) == null) return 'Invalid';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _reorderLevelController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Reorder Level',
                  prefixIcon: Icon(Icons.warning_amber),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  if (double.tryParse(value) == null) return 'Invalid';
                  return null;
                },
              ),

              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: const Icon(Icons.save),
                label: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Update Item'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
