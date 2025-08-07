import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../main.dart';

class EditProductPage extends StatefulWidget {
  final Product product;

  const EditProductPage({Key? key, required this.product}) : super(key: key);

  @override
  _EditProductPageState createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _descriptionController;
  late TextEditingController _stockController;
  late int _currentRating;
  File? _newImageFile;
  List<String> _colors = [];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product.name);
    _priceController = TextEditingController(text: widget.product.price.toString());
    _descriptionController = TextEditingController(text: widget.product.description);
    _stockController = TextEditingController(text: widget.product.stockQnt.toString());
    _currentRating = widget.product.rating;
    _colors = List.from(widget.product.color);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit ${widget.product.name}'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveChanges,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            _buildImageSection(),
            SizedBox(height: 20),

            // Name Field
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Product Name'),
            ),
            SizedBox(height: 16),

            // Price Field
            TextFormField(
              controller: _priceController,
              decoration: InputDecoration(labelText: 'Price'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            SizedBox(height: 16),

            // Description Field
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            SizedBox(height: 16),

            // Color Selection
            Text('Available Colors:', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: _colors.map((color) => Chip(
                label: Text(color),
                onDeleted: () => _removeColor(color),
              )).toList(),
            ),
            TextButton(
              onPressed: _addNewColor,
              child: Text('+ Add Color'),
            ),
            SizedBox(height: 16),

            SizedBox(height: 16),

            // Stock Quantity
            TextFormField(
              controller: _stockController,
              decoration: InputDecoration(labelText: 'Stock Quantity'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Column(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: _newImageFile != null
              ? Image.file(_newImageFile!, fit: BoxFit.cover)
              : (widget.product.image.startsWith('http')
              ? Image.network(widget.product.image, fit: BoxFit.cover)
              : Image.asset(widget.product.image, fit: BoxFit.cover)),
        ),
        SizedBox(height: 8),
        ElevatedButton(
          onPressed: _pickImage,
          child: Text('Change Image'),
        ),
      ],
    );
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _newImageFile = File(pickedFile.path));
    }
  }

  void _addNewColor() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New Color'),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: 'Color name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() => _colors.add(controller.text));
                Navigator.pop(context);
              }
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  void _removeColor(String color) {
    setState(() => _colors.remove(color));
  }

  Future<void> _saveChanges() async {
    final updatedProduct = Product(
      _nameController.text,
      _descriptionController.text,
      double.parse(_priceController.text),
      _colors,
      _newImageFile?.path ?? widget.product.image,
      _currentRating,
      int.parse(_stockController.text),
    );
    Navigator.pop(context, updatedProduct);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _stockController.dispose();
    super.dispose();
  }
}