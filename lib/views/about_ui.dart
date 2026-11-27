import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AboutUI extends StatelessWidget {
  const AboutUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      //ส่วนของ AppBar()
      appBar: AppBar(
        backgroundColor: Colors.grey.shade300,
        foregroundColor: Colors.black,
        title: Text(
          'สายด่วน THAILAND',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      //ส่วนของ body()
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 25,
              ),
              Text(
                'ผู้จัดทำ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 25,
              ),

              //รูปโลโก้มหาวิทยาลัย
              Image.asset(
                'assets/images/aboutme/saulogo.png',
                width: 130,
                height: 110,
                fit: BoxFit.contain,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                'มหาวิทยาลัยเอเชียอาคเนย์',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 50,
              ),

              //รูปนักศึกษาแบบวงกลม              
              CircleAvatar(
                radius: 65,
                backgroundImage: AssetImage(
                  'assets/images/aboutme/lift.jpg',
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                'รหัสนักศึกษา: 6819110017',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'ชื่อ-สกุลนักศึกษา: รัฐรวี ชาญณรงค์',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'อีเมลนักศึกษา: ratrawee4299@gmail.com',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'ชื่อสาขาวิชา: วิศวกรรมคอมพิวเตอร์',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'ชื่อคณะ: วิศวกรรมศาสตร์',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
