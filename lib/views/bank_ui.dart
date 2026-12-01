import 'package:flutter/material.dart';
import 'package:flutter_thai_hotline_app/models/hotline.dart';
import 'package:url_launcher/url_launcher.dart';

class BankUI extends StatefulWidget {
  const BankUI({super.key});

  @override
  State<BankUI> createState() => _BankUIState();
}

class _BankUIState extends State<BankUI> {
  //สร้างตัวแปร List สำหรับเก็บข้อมูลสายด่วน
  List<Hotline> bankData = [
    Hotline(
      name: 'ธนาคารกรุงเทพ',
      phone: '1333',
      image: 'assets/images/bank/bank_1.png',
    ),
    Hotline(
      name: 'ธนาคารออมสิน',
      phone: '1115',
      image: 'assets/images/bank/bank_2.png',
    ),
    Hotline(
      name: 'ธนาคารกสิกรไทย',
      phone: '02-888-8888',
      image: 'assets/images/bank/bank_3.png',
    ),
    Hotline(
      name: 'ธนาคารกรุงไทย',
      phone: '02-111-1111',
      image: 'assets/images/bank/bank_4.png',
    ),
    Hotline(
      name: 'ธนาคารกรุงศรีอยุธยา',
      phone: '1572',
      image: 'assets/images/bank/bank_5.png',
    ),
    Hotline(
      name: 'ธนาคารทหารไทยธนชาต',
      phone: '1428',
      image: 'assets/images/bank/bank_6.png',
    ),
    Hotline(
      name: 'ธนาคารซิตี้แบงก์',
      phone: '1588',
      image: 'assets/images/bank/bank_7.png',
    ),
    Hotline(
      name: 'ธนาคารแลนด์ แอนด์ เฮ้าส์',
      phone: '1327',
      image: 'assets/images/bank/bank_8.png',
    ),
    Hotline(
      name: 'ธนาคารอาคารสงเคราะห์',
      phone: '02-645-9000',
      image: 'assets/images/bank/bank_9.png',
    ),
    Hotline(
      name: 'ธนาคารไทยพาณิชย์',
      phone: '02-777-7777',
      image: 'assets/images/bank/bank_10.png',
    ),
    Hotline(
      name: 'ธนาคารเกียรตินาคินภัทร',
      phone: '02-165-5555',
      image: 'assets/images/bank/bank_11.png',
    ),
    Hotline(
      name: 'ธนาคารไทยเครดิต',
      phone: '02-697-5454',
      image: 'assets/images/bank/bank_12.png',
    ),
    Hotline(
      name: 'ธนาคารยูโอบี',
      phone: '02-285-1555',
      image: 'assets/images/bank/bank_13.png',
    ),
    Hotline(
      name: 'ธนาคารทิสโก้',
      phone: '02-633-6000',
      image: 'assets/images/bank/bank_14.png',
    ),
    Hotline(
      name: 'ธนาคารอิสลามแห่งประเทศไทย',
      phone: '02-204-2766',
      image: 'assets/images/bank/bank_15.png',
    ),
    Hotline(
      name: 'ธนาคารซีไอเอ็มบี ไทย',
      phone: '02-626-7777',
      image: 'assets/images/bank/bank_16.png',
    ),
  ];

  //เมธอดสำหรับโทรออก
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll('-', ''),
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
            'สายด่วน\nธนาคาร',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(
            height: 10,
          ),

          //รูปภาพหัวข้อธนาคาร
          Image.asset(
            'assets/images/bank/bank_0.png',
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
              itemCount: bankData.length,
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
                    //รูปโลโก้ธนาคาร
                    leading: Image.asset(
                      bankData[index].image!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),

                    //ชื่อธนาคาร
                    title: Text(
                      bankData[index].name!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    //เบอร์โทรศัพท์
                    subtitle: Text(
                      bankData[index].phone!,
                    ),

                    //ปุ่มโทรศัพท์
                    trailing: IconButton(
                      onPressed: () {
                        _makePhoneCall(
                          bankData[index].phone!,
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