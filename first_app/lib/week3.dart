import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: Text('Profile Card', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                CircleAvatar(
                  radius: 70,
                  backgroundImage: NetworkImage(
                    'https://scontent.fbkk17-1.fna.fbcdn.net/v/t39.30808-6/486511400_8896392310463111_2819491431554914675_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeH3l0w669Bsv-Bi5i6sTscmHEIDwaC9TZYcQgPBoL1Nllk9OVpNeaCzlb6J0OC6fLraeCV2t5CbG_Aw88no6iv5&_nc_ohc=7-1i-qbp7NwQ7kNvwHsqZD0&_nc_oc=AdlUCH_P_PGO3Ufk1ES_5aOvvVNpbMRSojt7Jp1VfbwRArXIuhqiR8_Se00Em-_MyOY&_nc_zt=23&_nc_ht=scontent.fbkk17-1.fna&_nc_gid=wFGGompJxW1UEg2EssAidA&oh=00_AfV-946HZXYLyKJXeYYORipHg9JK6cqSkCbUMHVYZZshNw&oe=68AF0E81',
                  ),
                ),
                SizedBox(height: 20),

                
                Text(
                  'นางสาวกัญญ์วรา พุฒพิมเสน',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),

                
                Text(
                  'รหัสนักศึกษา: 650710670',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                SizedBox(height: 5),

                
                Text(
                  'สาขาวิชาเอก: เทคโนโลยีสารสนเทศ',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                SizedBox(height: 20),

                
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
