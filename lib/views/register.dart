import 'package:chya_shop/api/network_status.dart';
import 'package:chya_shop/custom_ui/c_button.dart';
import 'package:chya_shop/custom_ui/custom_appbar.dart';
import 'package:chya_shop/provider/register_provider.dart';
import 'package:chya_shop/views/login.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Register extends StatelessWidget {
   Register({super.key});
  final _formKey = GlobalKey<FormState>();
  final emailRegex = RegExp(
  r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
);
final passwordRegex = RegExp(
  r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%^&*]).{6,}$'
);


  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: CustomAppBar(),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Consumer<RegisterProvider>(
          builder: (context, registerProvider, child) => 
           Container(
            constraints: BoxConstraints(
              maxWidth: 400,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey,width: 1.2),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                  offset: const Offset(0,4),
                )
              ]
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 15,),
                  const Text("REGISTER",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                              const SizedBox(height: 15),
          
              Padding(
               padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                child: TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return "Enter your name";
                    }else if(value.length <3){
                      return "Name must be more than 3 character";
                    }return null;
                  } 
                  ,
                  onChanged: (value){
                    registerProvider.setName(value.trim());
          
                  },
                  
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person_3_outlined),
                    labelText: "Name",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
               const SizedBox(height: 15),
               Padding(
                padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                 child: TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email_outlined),
                    labelText: "Email",
                    border: OutlineInputBorder()
                 
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Enter your email";
                    }else if(!emailRegex.hasMatch(value.trim())){
                      return "Enter valid email";

                    }return null;
                  },
                  onChanged: (value){
                    registerProvider.setEmail(value.trim());
                  },
                 
                 ),
               ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: registerProvider.isPasswordVisible,
                    
                    decoration: InputDecoration(
                      
                      prefixIcon: Icon(Icons.password_outlined),
                       suffixIcon: IconButton(onPressed: (){
                        registerProvider.togglePasswordVisible();
                        

                       }, icon: registerProvider.isPasswordVisible ?  Icon(Icons.visibility_off) :Icon(Icons.remove_red_eye)   ),
                      labelText: "Password",
                      border: OutlineInputBorder()
                       ),
                       validator: (value){
                        if(value == null || value.isEmpty){
                          return "Enter your password";
                        }else if(!passwordRegex.hasMatch(value.trim())){
                          return "Enter valid password";
                        }return null;
                       },
                       onChanged: (value) {
                         registerProvider.setPassword(value.trim());
                       },
                  ),
                ),
                     const SizedBox(height: 15),
                     CustomElevatedButton(
                        child:registerProvider.getRegisterStatus == NetworkStatus.loading ?
                         CircularProgressIndicator(
                          strokeWidth: 4.0,
                          color: Colors.white,
                          ):
                        Text("Register",style: TextStyle(fontSize: 20),),
                          minimumSize: Size(120, 48),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                           backgroundColor: const Color.fromARGB(233, 195, 154, 19),
                           foregroundColor: Colors.white,
                           onPressed: ()async {
                            if(_formKey.currentState!.validate()){
                              await registerProvider.submitData();
                              if(registerProvider.getRegisterStatus == NetworkStatus.success){
                              ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Register successfully"),
                                            backgroundColor: Colors.green,
                                            duration: Duration(seconds: 3), // shorter duration is better
                                          ),
                                        );

                                         Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (route) => false);
                                        

                                registerProvider.setRegisterStatus(NetworkStatus.idle);
                              }else if(registerProvider.getRegisterStatus == NetworkStatus.error){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(registerProvider.errorMessage ?? "Error saving data"),
                                  backgroundColor: Colors.red,
                                  duration: const Duration(seconds: 3),
                                ),
                              );

                                registerProvider.setRegisterStatus(NetworkStatus.idle );
                              }
          
                            }
                              },
                            ),
             
                      SizedBox(height: 15,),
                      RichText(
                        text:
                       TextSpan(text: "Already have an account?",
                        style: TextStyle(color: Colors.black,fontSize: 16),
                        children: [
                        const WidgetSpan(child: SizedBox(width: 5)),

                             TextSpan(
                text: "Login",
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                recognizer: TapGestureRecognizer()..onTap = () {
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Login()), (route) => false);
                }
                             )
                        ]
                      )),
                      SizedBox(height: 15,)
                    
                
          
          
                ],
              )),
          ),
        ),
        ),
      )
      

      );
  }
}