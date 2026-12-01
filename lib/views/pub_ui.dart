import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/hotline.dart';
import 'package:url_launcher/url_launcher.dart';

class PubUI extends StatefulWidget {
  const PubUI({super.key});

  @override
  State<PubUI> createState() => _PubUIState();
}

class _PubUIState extends State<PubUI> {
  //สร้างตัวแปร List สำหรับเก็บข้อมูลสายด่วน
  List<Hotline> pubData = [
    Hotline(
      name: 'การไฟฟ้านครหลวง',
      phone: '1130',
      image: 'assets/images/pubutil/pub_1.png',
    ),
    Hotline(
      name: 'การไฟฟ้าส่วนภูมิภาค',
      phone: '1129',
      image: 'assets/images/pubutil/pub_2.png',
    ),
    Hotline(
      name: 'การไฟฟ้าฝ่ายผลิต',
      phone: '1416',
      image: 'assets/images/pubutil/pub_3.png',
    ),
    Hotline(
      name: 'การประปานครหลวง',
      phone: '1125',
      image: 'assets/images/pubutil/pub_4.png',
    ),
    Hotline(
      name: 'การประปาส่วนภูมิภาค',
      phone: '1662',
      image: 'assets/images/pubutil/pub_5.png',
    ),
    Hotline(
      name: 'True',
      phone: '1242',
      image: 'assets/images/pubutil/pub_6.png',
    ),
    Hotline(
      name: 'dtac',
      phone: '1678',
      image: 'assets/images/pubutil/pub_7.png',
    ),
    Hotline(
      name: 'AIS',
      phone: '1175',
      image: 'assets/images/pubutil/pub_8.png',
    ),
    Hotline(
      name: 'TOT',
      phone: '1100',
      image: 'assets/images/pubutil/pub_9.png',
    ),
  ];

  //เมธอดสำหรับโทรออก
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(
            height: 15,
          ),

          //ข้อความหัวข้อ
          Text(
            'สายด่วน\nสาธารณูปโภค',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: 10,
          ),

          //รูปภาพหัวข้อสาธารณูปโภค
          Image.asset(
            'assets/images/pubutil/pub_0.png',
            width: MediaQuery.of(context).size.width * 0.65,
            height: 130,
            fit: BoxFit.contain,
          ),

          SizedBox(
            height: 15,
          ),

          //ส่วนแสดงรายการสายด่วน
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: 15,
              ),
              itemCount: pubData.length,
              separatorBuilder: (context, index) {
                return SizedBox(
                  height: 5,
                );
              },
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    //รูปโลโก้หน่วยงาน
                    leading: Image.asset(
                      pubData[index].image!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),

                    //ชื่อหน่วยงาน
                    title: Text(
                      pubData[index].name!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //เบอร์โทรศัพท์
                    subtitle: Text(
                      pubData[index].phone!,
                    ),

                    //ปุ่มโทรศัพท์
                    trailing: IconButton(
                      onPressed: () {
                        _makePhoneCall(
                          pubData[index].phone!,
                        );
                      },
                      icon: Icon(
                        Icons.phone_outlined,
                        color: Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}