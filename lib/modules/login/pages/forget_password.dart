import 'package:event_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        iconTheme: IconThemeData(color: theme.colorScheme.secondaryFixed),
        title: Text('Forget Password'),
        titleTextStyle: TextStyle(color: theme.colorScheme.secondaryFixed,
        fontSize: 20,
        fontWeight: FontWeight.w500,
        fontFamily: 'Inter',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppAssets.forgetPassword,height: MediaQuery.of(context).size.height*0.5,),
              CustomTextFormField(
                hintText: 'Email',
                prefixIcon: Image.asset(AppAssets.emailIcon,color: theme.colorScheme.secondary),
              ),
              SizedBox(height: 20),
              CustomButton(child: Text('reset password'), onTap: (){})
            ],
          ),
        ),
      ),
    );
  }
}
