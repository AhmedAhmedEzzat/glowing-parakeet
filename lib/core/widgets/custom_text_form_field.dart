import 'package:flutter/material.dart';
import '../theme/color_pallete.dart';

class CustomTextFormField extends StatefulWidget {
  final String? hintText;
  final Widget? prefixIcon;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final bool isPassword;

   CustomTextFormField(
      {super.key, this.hintText, this.prefixIcon, this.controller, this.onChanged, this.onFieldSubmitted,  this.isPassword=false,});


  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      obscureText: widget.isPassword ? obscureText : false,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.secondary,
      ),
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: EdgeInsets.all(8.0),
          child: widget.prefixIcon,
        ),
        prefixIconConstraints: BoxConstraints(
          maxHeight: 50,
          maxWidth: 50,
        ),

        hintText: widget.hintText,
        hintStyle:  TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: theme.colorScheme.secondary,
        ),
        suffixIcon: widget.isPassword ? GestureDetector(
          onTap: (){
            setState(() {
              obscureText=!obscureText;
            });
          },
          child: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            color: theme.colorScheme.secondary,
          ),
        ): null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: theme.colorScheme.primaryContainer,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: theme.colorScheme.primaryContainer,
            width: 1.5,),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: theme.colorScheme.primaryContainer,
            width: 1.5,),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: theme.colorScheme.primaryContainer,
            width: 1.5,),
        ),


      ),);
  }
}





