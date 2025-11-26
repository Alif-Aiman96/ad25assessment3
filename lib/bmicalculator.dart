import 'package:flutter/material.dart';

class BmiCalculator extends StatefulWidget {
  const BmiCalculator({super.key});

  @override
  State<BmiCalculator> createState() => _BmiCalculatorState();
}

class _BmiCalculatorState extends State<BmiCalculator> {

  double height = 0.0;
  TextEditingController weightController = TextEditingController();

  AlertDialog PopUp(double height, double weight){

    double bmi = weight/(height*height);
    String category = '';

    if(bmi<18.5){
      category = 'Underweight';
    }
    else if(bmi>=18.5 && bmi<25){
      category = 'Normal';
    }
    else if(bmi>=25 && bmi<30){
      category = 'OverWeight';
    }
    else if(bmi>=30 && bmi<35){
      category = 'Obese';
    }
    else if(bmi>=35){
      category = 'Extremely Obese';
    }

    return AlertDialog(
      title: Text("Your BMI"),
      content: Container(
        height: 100,
        child: Column(
          mainAxisAlignment : MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("${bmi}"),
            Text(category)
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BMI Calculator'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.network('https://i0.wp.com/ayurvedopedia.in/wp-content/uploads/2024/01/BMI-Calculator.png?fit=1200%2C628&ssl=1'),
              Text("Height (m)"),
              Text("${height.toStringAsFixed(2)} m"),
              Slider(
                  min: 0.00,
                  max: 3.00,
                  value: height,
                  onChanged: (heightvalue){
                setState(() {
                  height = heightvalue;
                });
              }),
        
              TextField(
                controller: weightController,
                decoration: InputDecoration(
                  labelText: 'Weight (kg)',
                  hintText: 'Please Insert Your Weight',
                  border: OutlineInputBorder()
                ),
              ),
        
              SizedBox(height: 30,),
              ElevatedButton(onPressed: (){
        
                double weight = double.parse(weightController.text);
        
                showDialog(context: context, builder: (BuildContext context) {
                  return PopUp(height, weight);
                },);
              }, child:
              Text("Calculate",style: TextStyle(color: Colors.white),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple
                ),

              ),
            ],
          ),
        ),
      ),
    );
  }
}
