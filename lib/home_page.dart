import 'package:flutter/material.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int count=0;
  void incrementCount(){
    setState(() {
      count++;
    });
  }

  void decrementCount(){
    if (count > 0) {
      setState(() {
        count--;
      });
    }
  }

  void resetCount(){
    setState(() {
      count= 0;
    });
  }

  Color getBackgroundColor() {
    if (count < 5) {
      return Colors.white;
    } else if (count < 10) {
      return Colors.yellow;
    } else if (count < 15) {
      return Colors.orange;
    } else if (count < 20) {
      return Colors.red;
    } else if (count < 25) {
      return Colors.purple;
    } else if (count < 30) {
      return Colors.blue;
    } else if (count < 35) {
      return Colors.teal;
    } else if (count < 40) {
      return Colors.brown;
    } else {
      return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getBackgroundColor(),

      appBar: AppBar(
        title: Text('Count App'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "$count",
              style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 35,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: incrementCount,
                    child: Text(
                        "+",
                      style: TextStyle(fontSize: 30,fontWeight: FontWeight.w200,color: Colors.white),
                    ),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
                SizedBox(width: 30,),
                ElevatedButton(onPressed: decrementCount,
                  child: Text(
                      '-',
                    style: TextStyle(fontSize: 30,fontWeight: FontWeight.w200,color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
              ],
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed:resetCount,
             child: Text(
                 'Reset',
               style: TextStyle(fontSize: 30,fontWeight: FontWeight.w200,color: Colors.white),
             ),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
            ),
          ],
        ),
      ),
    );
  }
}
