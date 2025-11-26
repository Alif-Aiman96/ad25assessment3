import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PizzaMenuPage extends StatefulWidget {
  const PizzaMenuPage({super.key});

  @override
  State<PizzaMenuPage> createState() => _PizzaMenuPageState();
}

class _PizzaMenuPageState extends State<PizzaMenuPage> {

  final List<Map<String, String>> pizzas =[
    {
      'name': 'Margherita',
      'description': 'Classic chesse and tomato base',
      'price': 'RM 15.00',
      'image': 'https://www.foodandwine.com/thmb/7BpSJWDh1s-2M2ooRPHoy07apq4=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/mozzarella-pizza-margherita-FT-RECIPE0621-11fa41ceb1a5465d9036a23da87dd3d4.jpg'
    },
    {
      'name': 'Pepperoni',
      'description': 'Loaded with spicy pepperoni slices',
      'price': 'RM 20.00',
      'image': 'https://ik.imagekit.io/smithfield/armour/4353bced-f940-00d0-8c6e-13a0a4a7f5c2/2ac60829-5178-4a6e-80cf-6ca43d862cee/Quick-and-Easy-Pepperoni-Pizza-700x700.jpeg?tr=w-1160,c-at_max,f-auto'
    },
    {
      'name': 'Veggie Delight',
      'description': 'Loaded with fresh veggies',
      'price': 'RM 16.00',
      'image': 'https://zucchini.co.ke/cdn/shop/files/ClassicVegDelight_1946x.jpg?v=1754662139'
    },
    {
      'name': 'BBQ chicken',
      'description': 'Tangy bbq sauce with chicken',
      'price': 'RM 22.00',
      'image': 'https://www.allrecipes.com/thmb/qZ7LKGV1_RYDCgYGSgfMn40nmks=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/AR-24878-bbq-chicken-pizza-beauty-4x3-39cd80585ad04941914dca4bd82eae3d.jpg'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF94EDF8),
        title: Text(
            'LePizza',
             style: TextStyle(
               color: Colors.black, fontWeight: FontWeight.bold
             ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 30,),
              Text("Explore Our Tasty Selection",
              style: GoogleFonts.gravitasOne(
                textStyle: TextStyle(color: Colors.redAccent)
              ),
              ),
              SizedBox(height: 30,),
              Expanded
                (child: ListView.builder(
                itemCount: pizzas.length,
                  itemBuilder: (context, index){
                  final pizza = pizzas[index];

                  return Card(
                    color: Color(0xFFECE841),
                    child: ListTile(
                      leading: Image.network(
                        pizza['image']!,
                            fit: BoxFit.cover,
                      ),
                      title: Text('${pizza['name']}Pizza'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(pizza ['description']!),
                          SizedBox(height: 5,),
                          Text(pizza['price']!, style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold, fontSize: 18),)
                        ],
                      ),
                      trailing: IconButton(onPressed: (){}, icon: Icon(Icons.chevron_right)),

                    ),
                  );
                  }
              ))
            ],
          ),
        ),
      ),
    );
  }
}

