import 'package:flutter/material.dart';

class Results extends StatelessWidget {
   Results({super.key ,required this.name,required this.bmi});
   String ?name;
   double bmi;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
          //  mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Align(
                  alignment: AlignmentGeometry.topLeft,
                child: IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon:Icon(Icons.arrow_back,size: 50,color: Colors.white,))),
              Align(
                
                alignment: AlignmentGeometry.topLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Text("Results", style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800,color: Colors.white),),
                )),
              SizedBox(height: 10,),
             
              Container(
                height: 300,
                width: 383,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                   color: Color(0xFF1A1F38),
                ),
                
                child: Column(
                  children: [
                    SizedBox(height: 45,),
                    Text(name!, style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800 ,color: Colors.green),),
                    SizedBox(height: 70,),
                    Text(bmi.round().toString(), style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800,color: Colors.white),),
                    SizedBox(height: 70,),
                    
          
                  ],
                ),
              ),
              SizedBox(height: 80,),
              Text(
                      
                      " thank you for using our app", style: TextStyle(fontSize: 22,fontWeight: FontWeight.w800 ,color: Colors.pink), textAlign: TextAlign.center,),
                   
            ],
          ),
        ),
      ),
    );
  }
}