import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Calc extends StatefulWidget {
  const Calc({super.key});

  @override
  State<Calc> createState() => _CalcState();
}

class _CalcState extends State<Calc> {
  num result = 0;
  int num1 = 0;
  int num2 = 0;
  String op =" "; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: Colors.green,width: 15)
          ),
          child:  Row(children: [
            const SizedBox(width: 10,),
            Container(
            alignment: Alignment.center,
            height: 100,
            width: 70,
            decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(26),
           ),
            child: Text("$num1",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ),
            const SizedBox(width: 20,),
              Text(op,
            style: TextStyle(fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold),),
           const SizedBox(width: 20,),
             Container(
              alignment: Alignment.center,
              height: 100,
              width: 70,
              decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(26), 
          ),
           child: Text("$num2",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ),
           const SizedBox(width: 30,),
            Text("=",
            style: TextStyle(fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold),),
           const SizedBox(width: 30,),
            Container(
              alignment: Alignment.center,
              height: 100,
              width: 80,
              decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(26), 
          ),
           child: Text("$result",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            ),
          ],),
        ),
        const SizedBox(height: 20,),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
             Text("The First Number",
              style: TextStyle(fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold),),
             const SizedBox(width: 20,),
               Text("The Second Number",
              style: TextStyle(fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold),),
             const SizedBox(width: 30,),
          ],),
        ),
       const SizedBox(height: 8,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              children: [
              InkWell(onTap: (){
                setState(() {
                  num1++;
                });
              }, 
              child: Container(
                alignment: Alignment.center,
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white)
                ),
                child: Text("+",
                  style: TextStyle(fontSize: 50,inherit: false,
                  color: Colors.green,
                 ),),
              ),),
              const SizedBox(width: 30,),
              InkWell(onTap: (){
                setState(() {
                  num1--;
                });
              }, 
              child: Container(
                alignment: Alignment.center,
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white)
                ),
                child: Text("-",
                  style: TextStyle(fontSize: 50,inherit: false,
                  color: Colors.green,
                 ),),
              ),)
            ],),
            Row(children: [
              InkWell(onTap: (){
                setState(() {
                  num2++;
                });
              }, 
              child: Container(
                alignment: Alignment.center,
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white)
                ),
                child: Text("+",
                  style: TextStyle(fontSize: 50,inherit: false,
                  color: Colors.green,
                 ),),
              ),),
              const SizedBox(width: 30,),
              InkWell(onTap: (){
                setState(() {
                  num2--;
                });
              }, 
              child: Container(
                alignment: Alignment.center,
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white)
                ),
                child: Text("-",
                  style: TextStyle(fontSize: 50,inherit: false,
                  color: Colors.green,
                 ),),
              ),)
            ],)
          ],
        ),
        const SizedBox(height: 30,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          InkWell(onTap: () {
            setState(() {
              result = num1 + num2;
              op = "+";
            });
          },
            child: Container(
              alignment: Alignment.center,
              width: 130,
              height: 40,
              decoration: BoxDecoration(
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "+",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  Addition",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),), ],)
              ),
            ),
          ),
          
          InkWell(onTap: () {
            setState(() {
              result = num1 - num2;
              op = "-";
            });
            
          },
            child: Container(
              alignment: Alignment.center,
              width: 180,
              height: 40,
              decoration: BoxDecoration(
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "-",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  Subtraction",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),), ],)
                
              ),
                    
            ),
          )
        ],),
        const SizedBox(height: 30,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          InkWell(onTap: () {
            setState(() {
              result = num1 * num2;
              op = "*";
            });
          },
            child: Container(
              alignment: Alignment.center,
              width: 200,
              height: 40,
              decoration: BoxDecoration(
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "*",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  Multiplication",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),), ],)
              ),
            ),
          ),
          
          InkWell(onTap: () {
            setState(() {
              result = num1 / num2;
              op = "/";
            });
          },
            child: Container(
              alignment: Alignment.center,
              width: 130,
              height: 40,
              decoration: BoxDecoration(
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "/",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  division",style: TextStyle(color: Colors.black,fontSize: 23,fontWeight: FontWeight.bold),), ],)
                
              ),
                    
            ),
          )
        ],),
        const SizedBox(height: 30,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          InkWell(onTap: () {
            setState(() {
              result = num1 ^ num2;
              op = "^";
            });
          },
            child: Container(
              alignment: Alignment.center,
              width: 200,
              height: 40,
              decoration: BoxDecoration(
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "^",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  exponentiation",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),), ],)
              ),
            ),
          ),
          
          InkWell(onTap: () {
            if(num2 != 0)
           { setState(() {
              result = num1 % num2;
              op = "%";
            });
          }},
            child: Container(
              alignment: Alignment.center,
              width: 130,
              height: 40,
              decoration: BoxDecoration(
                
                color: Colors.white,
                 boxShadow: [
                  BoxShadow(color: Colors.green,blurRadius: 20),
                 ],
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text.rich(
                TextSpan(children:[
                 TextSpan(text:  "%",style: TextStyle(color: Colors.green,fontSize: 23,fontWeight: FontWeight.bold),),
                 TextSpan(text:  "  modulus",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),), ],)
                
              ),
                    
            ),
          )
        ],),
        SizedBox(height: 50,),
        InkWell(onTap: () {
          setState(() {
            num1 = 0;
            num2 = 0;
            result = 0;
            op = " ";
          });
        },
          child: CircleAvatar(radius: 100,backgroundColor: Colors.green,
            child: Image.asset("assets/images/add.gif",width: 90,),),
        )
      ],),
    );
  }
}