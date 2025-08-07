import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../consts/categories.dart';
import '../../consts/validator.dart';
import 'package:http/http.dart' as http;


class UploadProductScreen extends StatefulWidget {
  const UploadProductScreen({
    super.key,
  });

  @override
  State<UploadProductScreen> createState() =>
      _UploadProductScreenState();
}

class _UploadProductScreenState extends State<UploadProductScreen> {
  //To be explained???????????????????
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController,
      _priceController,
      _descriptionController,
      _quantityController;
  String? categoryValue;
  @override
  void initState() {
    _titleController = TextEditingController(text: "");
    _priceController = TextEditingController(text: "");
    _descriptionController = TextEditingController(text: "");
    _quantityController = TextEditingController(text: "");

    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void clearForm() {
    _titleController.clear();
    _priceController.clear();
    _descriptionController.clear();
    _quantityController.clear();
  }

  Future<void> _uploadProduct() async {
    print("******************************");
    if(_titleController.text=="" || _priceController.text=="" || _quantityController.text=="" || _descriptionController.text==""){
      Fluttertoast.showToast(
        msg: "All fileds are required",
        toastLength: Toast.LENGTH_LONG,
        gravity:  ToastGravity.CENTER,
        backgroundColor: Colors.red,
        fontSize: 16.0,
      );
    }
    else{
      print("******************************");
      var url = "http://192.168.82.55/flutter_app_background/upload_product.php";
      var response = await http.post(Uri.parse(url), body: {
        "product_title" : _titleController.text,
        "product_price" : _priceController.text,
        "product_quantity": _quantityController.text,
        "product_description": _descriptionController.text,
      });
      print("******************************");
      var data = json.decode(response.body);
      print("******************************");
      if(data == "success"){
        print("******************************");
        Fluttertoast.showToast(
          msg: "Uploading product successful",
          toastLength: Toast.LENGTH_LONG,
          gravity:  ToastGravity.CENTER,
          backgroundColor: Colors.red,
          fontSize: 16.0,
        );
      }
      else{
        Fluttertoast.showToast(
          msg: "Failed to upload product",
          toastLength: Toast.LENGTH_LONG,
          gravity:  ToastGravity.CENTER,
          backgroundColor: Colors.red,
          fontSize: 16.0,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        //?????????????????????????????????????????????????????
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        //??????????
        bottomSheet: SizedBox(
          height: kBottomNavigationBarHeight + 10,
          child: Material(
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(12),
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.clear),
                  label: const Text(
                    "Clear",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  onPressed: () {},
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(12),
                    // backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.upload),
                  label: const Text(
                    "Upload Product",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  onPressed: () {
                    _uploadProduct();
                  },
                ),
              ],
            ),
          ),
        ),
        appBar: AppBar(
          title: Center(
            child: Text(
              "Add a new product",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                /* Image picker here ***********************************/


                const SizedBox(
                  height: 25,
                ),

                DropdownButton<String>(
                  hint: const Text("Select category",),
                  value: categoryValue,
                  items: AppCategories.categoriesDropdownList,
                  onChanged: (value){
                     setState(() {
                       categoryValue=value;
                     });
                  },
                ),
                const SizedBox(
                  height: 25,
                ),
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _titleController,
                          key: const ValueKey('Title'),
                          maxLength: 80,
                          minLines: 1,
                          maxLines: 2,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          decoration: const InputDecoration(
                            hintText: 'Product Title',
                          ),
                          validator: (value) {
                            return MyValidators.uploadProdTexts(
                              value: value,
                              toBeReturnedString: "Please enter a valid title",
                            );
                          },
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Flexible(
                              flex: 1,
                              child: TextFormField(
                                controller: _priceController,
                                key: const ValueKey('Price \$'),
                                keyboardType: TextInputType.number,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'^(\d+)?\.?\d{0,2}'),
                                  ),
                                ],
                                decoration: const InputDecoration(
                                    hintText: 'Price',
                                    prefix: Text(
                                        "\$",
                                        style: TextStyle(
                                            color:Colors.blue,
                                            fontSize: 16,
                                        ),
                                    ),
                                ),
                                validator: (value) {
                                  return MyValidators.uploadProdTexts(
                                    value: value,
                                    toBeReturnedString: "Price is missing",
                                  );
                                },
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Flexible(
                              flex: 1,
                              child: TextFormField(
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                controller: _quantityController,
                                keyboardType: TextInputType.number,
                                key: const ValueKey('Quantity'),
                                decoration: const InputDecoration(
                                  hintText: 'Qty',
                                ),
                                validator: (value) {
                                  return MyValidators.uploadProdTexts(
                                    value: value,
                                    toBeReturnedString: "Quantity is missed",
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          key: const ValueKey('Description'),
                          controller: _descriptionController,
                          minLines: 5,
                          maxLines: 8,
                          maxLength: 1000,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration(
                            hintText: 'Product description',
                          ),
                          validator: (value) {
                            return MyValidators.uploadProdTexts(
                              value: value,
                              toBeReturnedString: "Description is missed",
                            );
                          },
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: kBottomNavigationBarHeight + 10,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}