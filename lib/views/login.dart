import 'package:chya_shop/api/network_status.dart';
import 'package:chya_shop/custom_ui/c_button.dart';
import 'package:chya_shop/custom_ui/custom_appbar.dart';
import 'package:chya_shop/provider/home_provider.dart';
import 'package:chya_shop/provider/login_provider.dart';
import 'package:chya_shop/views/adminhome.dart';
import 'package:chya_shop/views/home.dart';
import 'package:chya_shop/views/register.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
   Login({super.key});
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
        child: 
        SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Consumer<LoginProvider>(
          builder: (context, loginProvider, child) => 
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
                  const Text("LOGIN",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                              const SizedBox(height: 15),
          
               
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
                    loginProvider.setEmail(value.trim());
                  },
                 
                 ),
               ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                  child: TextFormField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: loginProvider.isPasswordVisible,
                    
                    decoration: InputDecoration(
                      
                      prefixIcon: Icon(Icons.password_outlined),
                       suffixIcon: IconButton(onPressed: (){
                        loginProvider.togglePasswordVisible();
                        

                       }, icon: loginProvider.isPasswordVisible ?  Icon(Icons.visibility_off) :Icon(Icons.remove_red_eye)   ),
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
                        loginProvider.setPassword(value.trim());
                       },
                  ),
                ),
                     const SizedBox(height: 15),
                     CustomElevatedButton(
                        child:loginProvider.getLoginStatus == NetworkStatus.loading ?
                         CircularProgressIndicator(
                          strokeWidth: 4.0,
                          color: Colors.white,
                          ):
                        Text("Login",style: TextStyle(fontSize: 20),),
                          minimumSize: Size(120, 48),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(10)),
                           backgroundColor: const Color.fromARGB(233, 195, 154, 19),
                           foregroundColor: Colors.white,
                           onPressed: ()async {
                            if(_formKey.currentState!.validate()){
                              await loginProvider.saveData();
                              if(loginProvider.getLoginStatus == NetworkStatus.success){
                                final homeProvider = Provider.of<HomeProvider>(context, listen: false);
                                 await homeProvider.loadUserData();
                                 if(homeProvider.user!['role'] == 'admin'){
                                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Adminhome()), (route) => false);

                                 }else{
                                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Home()), (route) => false);
                                 }
                              ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Login successfully"),
                                            backgroundColor: Colors.green,
                                            duration: Duration(seconds: 3), // shorter duration is better
                                          ),
                                        );
                                      

                                loginProvider.setLoginStatus(NetworkStatus.idle);
                              }else if(loginProvider.getLoginStatus == NetworkStatus.error){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(loginProvider.errorMessage ?? "Error saving data"),
                                  backgroundColor: Colors.red,
                                  duration: const Duration(seconds: 3),
                                ),
                              );

                                loginProvider.setLoginStatus(NetworkStatus.idle );
                              }
          
                            }
                              },
                            ),
             
                      SizedBox(height: 15,),
                                            RichText(
                        text:
                       TextSpan(text: "Don't have an account?",
                        style: TextStyle(color: Colors.black,fontSize: 16),
                        children: [
                        const WidgetSpan(child: SizedBox(width: 5)),

                             TextSpan(
                text: "Register",
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                recognizer: TapGestureRecognizer()..onTap = () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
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