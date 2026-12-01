import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/hotline.dart';
import 'package:url_launcher/url_launcher.dart';

class EmgUI extends StatefulWidget {
  const EmgUI({super.key});

  @override
  State<EmgUI> createState() => _EmgUIState();
}

class _EmgUIState extends State<EmgUI> {
  //สร้างตัวแปร List สำหรับเก็บข้อมูลสายด่วน
  List<Hotline> emgData = [
    Hotline(
      name: 'เหตุด่วนเหตุร้าย',
      phone: '191',
      image: 'assets/images/emergency/emg_1.png',
    ),
    Hotline(
      name: 'แจ้งไฟไหม้ สัตว์เข้าบ้าน',
      phone: '199',
      image: 'assets/images/emergency/emg_2.png',
    ),
    Hotline(
      name: 'สายด่วนรถหาย (ตำรวจแห่งชาติ)',
      phone: '1192',
      image: 'assets/images/emergency/emg_3.png',
    ),
    Hotline(
      name: 'อุบัติเหตุทางน้ำ',
      phone: '1196',
      image: 'assets/images/emergency/emg_4.png',
    ),
    Hotline(
      name: 'แจ้งคนหาย',
      phone: '1300',
      image: 'assets/images/emergency/emg_5.png',
    ),
    Hotline(
      name: 'ศูนย์ปลอดภัยคมนาคม',
      phone: '1356',
      image: 'assets/images/emergency/emg_6.png',
    ),
    Hotline(
      name: 'หน่วยแพทย์กู้ชีพ',
      phone: '1554',
      image: 'assets/images/emergency/emg_7.png',
    ),
    Hotline(
      name: 'ศูนย์เอราวัณ',
      phone: '1646',
      image: 'assets/images/emergency/emg_8.png',
    ),
    Hotline(
      name: 'เจ็บป่วยฉุกเฉิน',
      phone: '1669',
      image: 'assets/images/emergency/emg_9.png',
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
            'สายด่วน\nอุบัติเหตุ-เหตุฉุกเฉิน',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: 10,
          ),

          //รูปภาพหัวข้อเหตุฉุกเฉิน
          Image.asset(
            'assets/images/emergency/emg_0.png',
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
              itemCount: emgData.length,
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
                      emgData[index].image!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),

                    //ชื่อหน่วยงาน
                    title: Text(
                      emgData[index].name!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //เบอร์โทรศัพท์
                    subtitle: Text(
                      emgData[index].phone!,
                    ),

                    //ปุ่มโทรศัพท์
                    trailing: IconButton(
                      onPressed: () {
                        _makePhoneCall(
                          emgData[index].phone!,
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