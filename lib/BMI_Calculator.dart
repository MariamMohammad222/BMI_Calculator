import 'package:flutter/material.dart';
import 'package:flutter_application_1/Results.dart';

class BmiCalculator extends StatefulWidget {
  const BmiCalculator({super.key});

  @override
  State<BmiCalculator> createState() => _BmiCalculatorState();
}
double _value = 110;
int weight=20;
int age=20;
String? _selectedGender;
double ? result;


class _BmiCalculatorState extends State<BmiCalculator> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Color(0xFF1A1F38),
          title: Center(child: Text("BMI Calculator" , style: TextStyle( color: Colors.white, fontWeight: FontWeight.bold,fontSize: 35),)),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal:0 ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    // ------------------ FEMALE ------------------
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          _selectedGender = "female";  // <<< أهم خطوة
          setState(() {});
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: _selectedGender == "female"
                ? Colors.blue       // لو مختارة → أزرق
                : Color(0xFF1A1F38), // لو مش مختارة → لونها العادي
          ),
          height: 159,
          width: 136,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/venus.png', width: 68, height: 62),
              SizedBox(height: 10),
              Text(
                'female',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
      ),
    ),

    // ------------------ MALE ------------------
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          _selectedGender = "male";   // <<< هنا نفس الكلام
          setState(() {});
        },
        child: Container(
          height: 159,
          width: 136,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: _selectedGender == "male"
                ? Colors.blue
                : Color(0xFF1A1F38),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/mars.png', width: 68, height: 62),
              SizedBox(height: 10),
              Text(
                'male',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
      ),
    ),
  ],
),

                SizedBox(height: 35,),
                Container(
                  width: 334,
                  height: 189,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                     color: Color(0xFF1A1F38),
                  ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 35,),
                RichText(text:  TextSpan(
                  children: [
                    TextSpan(text: 'Height', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500)),
                    TextSpan(text: ' cm', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w400)),
                  ]
                )),
                SizedBox(height:40,),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: Colors.indigo,
                    inactiveTrackColor: Colors.grey,
                    thumbColor: Colors.red,
                    overlayColor: Colors.red.withOpacity(0.3),
                    trackHeight: 2,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10),
                    showValueIndicator: ShowValueIndicator.alwaysVisible,
                    overlappingShapeStrokeColor: Colors.amber,
                   // thumbSize: MaterialStatePropertyAll(Size(20, 20)),
                     valueIndicatorShape: PaddleSliderValueIndicatorShape(
            
                     ),
            valueIndicatorColor: Colors.red, // ده اللون الأحمر للـ value indicator
                valueIndicatorTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
            
                    
                  ),
                  child: Slider(
                    value: _value,
                    label: _value.round().toString(),
                    min: 0,
                    max: 220,
                    onChanged: (v) {
            setState(() {
              _value = v;
            });
                    },
                  ),
                ),
              ],
            ),
               
                ),
            
                SizedBox(height: 35,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20 ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [Container(
                      height: 159,
                          width: 136,
                         decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                             color: Color(0xFF1A1F38),
                          ),
                          child:  Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            
                              Text('weight', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),) ,
                              SizedBox(height: 10,),
                              Text(weight.toString(), style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Container(
                                    
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white,),
                                    child: 
                                     
                                      Center(child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            weight++;
                                          });
                                        },
                                        child: Icon(Icons.add)))),
                                    
                                 
                                 Container(
                                    
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white,),
                                    child: 
                                     
                                      Center(child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            weight--;
                                          });
                                        },
                                        child: Icon(Icons.remove)))),
                                
                              ])
                  
                            ],
                          ),
                  
                    ),
                    Container(
                      height: 159,
                          width: 136,
                         decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                             color: Color(0xFF1A1F38),
                          ),
                          child:  Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            
                              Text('age', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),) ,
                              SizedBox(height: 10,),
                              Text(age.toString(), style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Container(
                                    
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white,),
                                    child: 
                                     
                                      Center(child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            age++;
                                          });
                                        },
                                        child: Icon(Icons.add)))),
                                    
                                 
                                 Container(
                                    
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white,),
                                    child: 
                                     
                                      Center(child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            age--;
                                          });
                                        },
                                        child: Icon(Icons.remove)))),
                                
                              ])
                  
                            ],
                          ),
                  
                    ),
            
                    
                    ]
                  ),
                ),
                SizedBox(height: 30,),
                
                   InkWell(
                     onTap: () {
                       

                       String namee;
                         result = weight / ((_value / 100) * (_value / 100));
                         if (result! < 18.5) {
                           namee = 'Underweight';
                         } else if (result! < 25) {
                           namee = 'Normal';
                         } else {
                           namee = 'Overweight';
                         }
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>Results(name: namee, bmi: result!) ));
                     },
                     child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xFFEB1555),
                      ),
                        //color: Color(0xFFEB1555),
                        child:   
                       Center(child: Text('Calculate', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),)),
                                       ),
                   ),
                
              
                      
             
              ],
            ),
          ),
        ),
      ),
    );
  }
}  

