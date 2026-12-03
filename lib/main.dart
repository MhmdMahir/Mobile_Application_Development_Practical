import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Road Tax Calculator',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Road Tax Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  //declare variable
  String _carRegistrationNum = "";
  int _engineCapacity = 0;
  String _carType = "";
  String _selectedCarType = "";
  bool _isEast = false;
  bool _isCalculated = false;
  double _totalRoadTaxPrice = 0.0;
  double _roadTax = 0.0;
  // controller
  final TextEditingController _carRegistrationCtrl = TextEditingController();
  final TextEditingController _engineCapController = TextEditingController();
  final TextEditingController _carTypeController = TextEditingController();
  // form Key
  final _formKey = GlobalKey<FormState>();

  // validation
  String? _carRegValidator(String? value){
    if(value==null || value.trim().isEmpty){
      return "please enter car number";
    }

    return null;
  }

  String? _carTypeValidator(String? value){
    if(value==null || value.trim().isEmpty){
      return "please enter car type";
    }

    if(value != "Private" && value != "Commercial"){
      return "private or commercial";
    }

    return null;
  }

  String? _engineCapValidator(String? value){
    if(value==null || value.trim().isEmpty){
      return "please enter engine cap";
    }

    int? parsed = int.tryParse(value);

    if(parsed! <= 0 ){
      return "please enter a valid digit";
    }

    return null;
  }
  //calculation

  void _roadTaxCalculation(){
    if(!_formKey.currentState!.validate()){
      return;
    }

    _carRegistrationNum = _carRegistrationCtrl.text;
    _engineCapacity = int.parse(_engineCapController.text);
    _carType = _carTypeController.text;
    _selectedCarType = _carType;

    setState(() {
      if(_selectedCarType == "Private"){
        if(_engineCapacity <= 1000){
          _roadTax = 20.00;
        }else if(_engineCapacity > 1000 && _engineCapacity <= 1200){
          _roadTax = 55.00;
        }else if(_engineCapacity > 1200 && _engineCapacity <= 1400){
          _roadTax = 70.00;
        }else if(_engineCapacity > 1401 && _engineCapacity <= 1600){
          _roadTax = 90.00;
        }else{
          _roadTax = 200.00;
        }
      }
      if(_selectedCarType == "Commercial"){
        if(_engineCapacity <= 1000){
          _roadTax = 30.00;
        }else if(_engineCapacity > 1000 && _engineCapacity <= 1200){
          _roadTax = 65.00;
        }else if(_engineCapacity > 1200 && _engineCapacity <= 1400){
          _roadTax = 80.00;
        }else if(_engineCapacity > 1401 && _engineCapacity <= 1600){
          _roadTax = 100.00;
        }else{
          _roadTax = 220.00;
        }
      }

      if(_isEast){
        double discount = _roadTax * 0.1;
        _totalRoadTaxPrice = _roadTax - discount;
      } else{
        _totalRoadTaxPrice = _roadTax;
      }

      _isCalculated = true;
    });

  }

  //alertdialog

  //snack bar message
  void _showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(
     SnackBar(
         content: Text(message))
    );
  }

  //reset
  void reset(){
    _showMessage("form is reset");
    _carRegistrationCtrl.clear();
    _engineCapController.clear();

    _formKey.currentState!.reset();

    setState(() {
      _carRegistrationNum = "";
      _engineCapacity = 0;
      _carType = "";
      _selectedCarType = "";
      _isEast = false;
      _isCalculated = false;
      _totalRoadTaxPrice = 0.0;
      _roadTax = 0.0;

    });

  }

  //dispose
  @override
  void dispose() {

    _carRegistrationCtrl.dispose();
    _engineCapController.dispose();
    _carTypeController.dispose();

    super.dispose();
  }

  //output
  Widget _buildResult(){
    return Card(
      //color: Colors.grey,
      shadowColor: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text("Road Tax Price",
              style: TextStyle(
                fontSize: 30,
                color: Colors.green
              ),
            ),
            Divider(),
            SizedBox(height: 10,),
            Container(
              alignment: .topStart,
              child: Row(
                children: [
                  Text(
                    "Car Registration Num: ",
                  ),
                  SizedBox(width: 58,),
                  Text(_carRegistrationNum,
                    style: TextStyle(
                        color: Colors.pink
                    ),)
                ],
              ),
            ),

            SizedBox(height: 10,),

            Container(
                alignment: .topStart,
                child: Row(
                  children: [
                    Text("Road tax price : "),
                    SizedBox(width: 100),
                    Text("RM ${_totalRoadTaxPrice.toStringAsFixed(2)}",
                      style: TextStyle(
                          color: Colors.pink
                      ),)
                  ],
                )),
            SizedBox(height: 10,),
            Container(
                alignment: .topStart,
                child: Row(
                  children: [
                    Text("Selected Car Type: "),
                    SizedBox(width: 80,),
                    Text(_selectedCarType,
                      style: TextStyle(
                        color: Colors.pink
                      ),
                    )
                  ],
                )),
          ],
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Column(
                mainAxisAlignment: .start,
                crossAxisAlignment: .stretch,
                children: [
                  Icon(Icons.car_rental,
                    size: 50,
                    color: Colors.brown,
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: Text(
                        "Road Tax Calculator",
                      style: TextStyle(
                        fontSize: 20,
                        decorationThickness: 20,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 30,),
              TextFormField(
                controller: _carRegistrationCtrl,
                validator: _carRegValidator,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  icon: Icon(Icons.app_registration),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),

              TextFormField(
                controller: _engineCapController,
                validator: _engineCapValidator,
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  icon: Icon(Icons.pending),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),

              TextFormField(
                controller: _carTypeController,
                validator: _carTypeValidator,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(
                  icon: Icon(Icons.type_specimen),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10,),
              SwitchListTile(
                title: Text("Is east?"),
                  subtitle: Text("Discount 10%"),
                  value: _isEast,
                  onChanged: (value){
                    setState(() {
                      _isEast = value;

                    });
                  },
                
                  ),
              ElevatedButton(
                  onPressed: _roadTaxCalculation,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.indigoAccent),
                    foregroundColor: WidgetStatePropertyAll(Colors.black),
                  ),
                  child: Text("Calculate"),
              ),
              ElevatedButton(
                  onPressed: reset,

                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.grey.shade50),
                  foregroundColor: WidgetStatePropertyAll(Colors.black),
                ),
                  child: Text("reset"),
              ),

              if(_isCalculated)
                _buildResult()
            ],
          ),
        ),
      ),

    );
  }
}
