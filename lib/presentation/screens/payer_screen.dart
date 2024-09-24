import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tourism/presentation/router/app_router.dart';
import 'package:url_launcher/url_launcher.dart';

class PayerDetails extends StatelessWidget {
   PayerDetails({Key? key, required this.myoffer, required this.tripName, required this.price})
      : super(key: key);
  final Map<dynamic, dynamic> myoffer;
  final String tripName;
  final String price;
  // Define the URL to open
  var url = 'https://www.google.com/maps?q=';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(tripName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [const SizedBox(
              height: 10,
            ),
              Center(
                child: Text(
                  myoffer['name'],
                  style:  TextStyle(
                      fontSize: 40.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(
                height: 10,
              ),

              Image.network(myoffer['image']),
              const SizedBox(
                height: 35,
              ),
              const SizedBox(
                height: 10,
              ),  Center(
                child: Text(
                  ' Trip Description',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Center(
                  child: SizedBox(

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                          myoffer['description'],

                          style:  TextStyle(fontSize: 15.sp, color: Colors.black),
                        ),
                    ),
                  ),
              ),
              Card(child: Text('Price  $price',style: TextStyle(fontSize: 15.sp),)),

              Center(
                child: Text(
                  ' Agency contact',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),Center(
                  child: SizedBox(
                height: 40.h,
                child: Card(
                  color: Colors.grey[100],
                  elevation: 3,
                  child: Row(
                    children: [
                      const Icon(Icons.place, size: 25),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        child: GestureDetector(onTap: () {
                          final Uri mapurl =
                          Uri.parse('https://www.google.com/maps?q=${myoffer['address']}');
                          launchUrl(mapurl,mode: LaunchMode.externalApplication);
                        },
                          child: Text(
                            myoffer['address'],overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style:  TextStyle(fontSize: 16.sp, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
               SizedBox(
                height: 7.h,
              ),
              Center(
                  child: SizedBox(
                height: 40.h,
                child: Card(
                  color: Colors.grey[100],
                  elevation: 3,
                  child: Row(
                    children: [
                      const Icon(Icons.phone_android_outlined, size: 25),
                      const SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () {
                          final Uri phoneLaunchUri = Uri(
                            scheme: 'tel',
                            path: myoffer['phone'],
                          );
                          launchUrl(phoneLaunchUri);
                        },
                        child: Text(
                          myoffer['phone'],
                          style:
                               TextStyle(fontSize: 16.sp, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
              const SizedBox(
                height: 7,
              ),
              Center(
                  child: SizedBox(
                height: 40.h,
                child: Card(
                  color: Colors.grey[100],
                  elevation: 3,
                  child: Row(
                    children: [
                      const Icon(Icons.ac_unit_outlined, size: 25),
                      const SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () {
                          final Uri url =
                              Uri.parse('https://${myoffer['website']}');
                          launchUrl(url,
                              webViewConfiguration: const WebViewConfiguration(
                                  enableJavaScript: true),
                              mode: LaunchMode.externalApplication);
                        },
                        child: Text(
                          myoffer['website'],
                          style:
                               TextStyle(fontSize: 16.sp, color: Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
              // const Spacer(),
              SizedBox(
                height: 10.h,
              ),
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: MaterialButton(
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.request, arguments: {
                      'name': myoffer['name'],
                      'tripname': tripName,
                    });
                  },
                  color: Colors.amber,
                  child: Text(
                    'Request',
                    style:
                        TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
