import 'package:fayton_design/presentation/core/phone_input_formatter.dart';
import 'package:fayton_design/presentation/ui/OTP/view/otp_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fayton_design/presentation/components/button/primary_button.dart';

class PasswordBody extends StatelessWidget {
  const PasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    String phone = '';
    return Scaffold(
      backgroundColor: Color(0xffF2F2F2),
      appBar: AppBar(
        backgroundColor: Color(0xffF2F2F2),
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Şifrəni yenilə',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                  color: Color(0xffFFFFFF),
                  borderRadius: BorderRadius.circular(16)
                  ),
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text("Mobil nömrə", style: TextStyle(fontSize: 16)),
                        SizedBox(height: 6),
                        TextFormField(
                          onChanged: (value) => phone =value,
                          keyboardType: TextInputType.numberWithOptions(),
                          textInputAction: TextInputAction.next,
                          inputFormatters: [PhoneInputFormatter()],
                          style: TextStyle(fontSize: 16),
                          decoration: InputDecoration(
                            prefixIcon: const Padding(
                              padding: EdgeInsetsGeometry.only(
                                left: 16,
                                right: 4,
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 16),
                                child: Text(
                                  '+994',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xff8C8C8C),
                                  ),
                                ),
                              ),
                            ),
                            hintText: '(___) ___ __ __',
                            hintStyle: TextStyle(color: Color(0xff8C8C8C)),
                            fillColor: const Color(0xFFF5F5F5),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        Spacer(),
                        PrimaryButton(
                          title: 'Davam et',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OtpPage(phone: '+994 $phone'),
                              ),
                            );
                          },
                        ),
                      ],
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
