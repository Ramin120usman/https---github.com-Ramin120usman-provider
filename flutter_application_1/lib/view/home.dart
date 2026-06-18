import 'package:flutter/material.dart';
import 'package:flutter_application_1/viewmodel/viewmodel.dart';
import 'package:provider/provider.dart';

class homescreen extends StatelessWidget {
  const homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("provider"),
      ),
      body: Center(
        child: Consumer<colorprovider>(
          builder: (context, Provider, child){
            return Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
              color: Provider.circlecolor,
              shape: BoxShape.circle,
              ),
            );
          } ,
          ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Provider.of<colorprovider>(
          context,
          listen:false,
          ).changecolor();
      },
      child: Icon(Icons.ac_unit_sharp),
      ),
    );
  }
}