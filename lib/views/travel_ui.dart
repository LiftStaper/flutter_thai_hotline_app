import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/hotline.dart';
import 'package:url_launcher/url_launcher.dart';

class TravelUI extends StatefulWidget {
  const TravelUI({super.key});

  @override
  State<TravelUI> createState() => _TravelUIState();
}

class _TravelUIState extends State<TravelUI> {
  //สร้างตัวแปร List สำหรับเก็บข้อมูลสายด่วน
  List<Hotline> travelData = [
    Hotline(
      name: 'กรมทางหลวงชนบท',
      phone: '1146',
      image: 'assets/images/travel/travel_1.png',
    ),
    Hotline(
      name: 'ตำรวจท่องเที่ยว',
      phone: '1155',
      image: 'assets/images/travel/travel_2.png',
    ),
    Hotline(
      name: 'ตำรวจทางหลวง',
      phone: '1193',
      image: 'assets/images/travel/travel_3.png',
    ),
    Hotline(
      name: 'ข้อมูลจราจร',
      phone: '1197',
      image: 'assets/images/travel/travel_4.png',
    ),
    Hotline(
      name: 'ขสมก.',
      phone: '1348',
      image: 'assets/images/travel/travel_5.png',
    ),
    Hotline(
      name: 'บขส.',
      phone: '1490',
      image: 'assets/images/travel/travel_6.png',
    ),
    Hotline(
      name: 'เส้นทางบนทางด่วน',
      phone: '1543',
      image: 'assets/images/travel/travel_7.png',
    ),
    Hotline(
      name: 'กรมทางหลวง',
      phone: '1586',
      image: 'assets/images/travel/travel_8.png',
    ),
    Hotline(
      name: 'การรถไฟแห่งประเทศไทย',
      phone: '1690',
      image: 'assets/images/travel/travel_9.png',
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
            'สายด่วน\nการเดินทาง',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: 10,
          ),

          //รูปภาพหัวข้อการเดินทาง
          Image.asset(
            'assets/images/travel/travel_0.png',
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
              itemCount: travelData.length,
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
                      travelData[index].image!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),

                    //ชื่อหน่วยงาน
                    title: Text(
                      travelData[index].name!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //เบอร์โทรศัพท์
                    subtitle: Text(
                      travelData[index].phone!,
                    ),

                    //ปุ่มโทรศัพท์
                    trailing: IconButton(
                      onPressed: () {
                        _makePhoneCall(
                          travelData[index].phone!,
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