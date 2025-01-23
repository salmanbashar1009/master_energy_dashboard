import 'package:battary_warranty_dashboard/view/admin_overview_screen.dart';
import 'package:battary_warranty_dashboard/view/home_screen.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/customTextfield.dart';
import 'package:battary_warranty_dashboard/view/login_page/login_utils/login_button.dart';
import 'package:battary_warranty_dashboard/view_models/obscure_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final _emailController = TextEditingController();
  final _passWordController = TextEditingController();
  LoginScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final obs = context.watch<ObscureProvider>();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 1440
          ),
          child: Row(
            children: [
              //image starts from here
              Expanded(
                flex: 1,
                child: Container(
                  color: Color(0xFFF6F8FA),
                  child: Stack(
                    children: [
                      //Master logo
                      //----------------------------------------------------------------
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: 180.w,
                          height: 230.h,
                          child: Image.asset(
                            "assets/images/logo.png",
                          ),
                        ),
                      ),

                      //-----------------------------------------------------------------------

                      //battery logo
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: SizedBox(
                            width: 529.w,
                            height: 236.h,
                            child: Image.asset(
                              "assets/images/bat.png",
                              fit: BoxFit.cover,
                            )),
                      ),
                    ],
                  ),
                ),
              ),

              //login container starts from here
              Expanded(
                flex: 1,
                child: Container(
                  color: Color(0xFFFFFFFF),
                  child: Padding(
                    padding: EdgeInsets.all(86),
                    child: Center(
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.3,
                        height: 600.h,
                        child: Container(
                          child: Column(children: [
                            //---------------------------------------------------------------
                            //login text Title
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                "Log in",
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1D1F2C)),
                              ),
                            ),

                            //------------------------------------------------------------------------
                            SizedBox(
                              height: 50.h,
                            ),
                            //------------------------------------------------------------------------
                            //custom textfield of Email

                            Align(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  "Email",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF1D1F2C)),
                                )),
                            SizedBox(
                              height: 6.h,
                            ),
                            //textfield
                            MyTextfield(
                              controller: _emailController,
                              hinText: "Enter Email",
                              obsecureText: false,
                            ),
                            //--------------------------------------------------------------------

                            //------------------------------------------------------------------------
                            SizedBox(
                              height: 12.h,
                            ),
                            //------------------------------------------------------------------------
                            //custom textfield of Email

                            Align(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  "Password",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF1D1F2C)),
                                )),
                            SizedBox(
                              height: 6.h,
                            ),
                            //textfield
                            MyTextfield(
                              controller: _passWordController,
                              hinText: "***********",
                              obsecureText: obs.obsText,
                              suffixIcon: GestureDetector(
                                  onTap: obs.toggle,
                                  child: Consumer<ObscureProvider>(
                                    builder: (obs, value, child) => Icon(
                                        value.obsText
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined),
                                  )),
                            ),

                            //-------------------------------------------------------------------
                            //forget paasword
                            Align(
                                alignment: Alignment.bottomRight,
                                child: GestureDetector(
                                  onTap: () {
                                    //use the forgot pass logics
                                  },
                                  child: Text(
                                    "forgot Password?",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xffE11E1B),
                                            decoration: TextDecoration.underline,
                                            decorationColor:
                                                const Color(0xffE11E1B)),
                                  ),
                                )),

                            //--------------------------------------------------------------------
                            //--------------------------------------------------------------------
                            SizedBox(
                              height: 32.h,
                            ),
                            //--------------------------------------------------------------------

                            //--------------------------------------------------------------------
                            //login Button
                            //--------------------------------------------------------------------
                            LoginButton(
                                onTap: () {
                                  //use the login methods
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              AdminOverviewScreen()));
                                },
                                text: "log in",
                                color: Color(0xFFE11E1B),
                                textColor: Color(0xFFFFFFFF)),
                            //--------------------------------------------------------------------

                            // MyTilecard(
                            //   imgpath: ("assets/images/user1.png"),
                            //   titleName: "safrid",
                            //   titleDiscription: "hekllo",
                            //   TimeUpdate: "1 days ago ",
                            // ),
                          ]),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
