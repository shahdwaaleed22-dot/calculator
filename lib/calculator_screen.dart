import 'package:flutter/material.dart';
import 'calculator_colors.dart';
import 'Button_calculator.dart';

class calculatorScreen extends StatefulWidget {
  static const String routeName = 'calculator';

  @override
  State<calculatorScreen> createState() => _calculatorScreenState();
}

class _calculatorScreenState extends State<calculatorScreen> {
  String resText='';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CalculatorColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.centerRight,
                child: Text(resText,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,

                            spacing: 8,

                            children: [
                              ButtonCalculator(
                                text: 'Ac',
                                background: CalculatorColors.lightGray,
                                backgroundTextColor:
                                    CalculatorColors.whiteColor,
                                onButton: clear,

                              ),
                              ButtonCalculator(
                                text: '',
                                background: CalculatorColors.lightGray,
                                backgroundTextColor:
                                    CalculatorColors.whiteColor,
                                onButton: onBack,
                                icons: true,

                              ),
                              ButtonCalculator(
                                text: '/',
                                background: CalculatorColors.darkBlueColor,
                                backgroundTextColor:
                                    CalculatorColors.whiteColor,
                                onButton: onOperator,

                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,

                            spacing: 8,

                            children: [
                              ButtonCalculator(
                                text: '7',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '8',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '9',
                                onButton: button,

                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,

                            spacing: 8,

                            children: [
                              ButtonCalculator(
                                text: '4',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '5',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '6',
                                onButton: button,

                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: 8,

                            children: [
                              ButtonCalculator(
                                text: '1',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '2',
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '3',
                                onButton: button,

                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Expanded(
                          child: Row(
                            spacing: 4,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ButtonCalculator(
                                text: '0',
                                flex: 2,
                                onButton: button,

                              ),
                              ButtonCalculator(
                                text: '.',
                                onButton: button,

                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                    ButtonCalculator(
                      text: '*',
                      flex: 2,
                      background: CalculatorColors.darkBlueColor,
                      backgroundTextColor:
                      CalculatorColors.whiteColor,
                      onButton: onOperator,

                    ),

                    ButtonCalculator(
                      text: '-',
                      flex: 2,
                      background: CalculatorColors.darkBlueColor,
                      backgroundTextColor:
                      CalculatorColors.whiteColor,
                      onButton: onOperator,

                    ),

                    ButtonCalculator(
                      text: '+',
                      flex: 3,
                      background: CalculatorColors.darkBlueColor,
                      backgroundTextColor:
                      CalculatorColors.whiteColor,
                      onButton: onOperator,

                    ),

                    ButtonCalculator(
                      text: '=',
                      flex: 3,
                      background: CalculatorColors.lightBlueColor,
                      backgroundTextColor:
                      CalculatorColors.whiteColor,
                      onButton: equal,

                    ),



                  ],
                  ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void  button(String text){
    if(text=='.'&&resText.contains('.')){
      return;
    }
   resText+=text;
   setState(() {

   }
   );
}
String operator='';
  String lhs='';
void onOperator(String clickOperator){
  if(operator.isEmpty){
    lhs=resText;

  }
  else{
    String rhs=resText;
   lhs= calculator(lhs,operator,rhs);
  }
  operator=clickOperator;
  resText='';
setState(() {

});

}
void equal(String text){
   String rhs=resText;
resText=calculator(lhs, operator, rhs);
lhs='';
operator='';
setState(() {

});


}

void clear(String text){
  lhs='';
  operator='';
  resText='';
  setState(() {

  });
}
void onBack(String text){
  if(resText.isEmpty){
    return;
  }
     resText=resText.substring(0,resText.length-1);
     setState(() {

     });
}


  String calculator(String lhs, String operator, String rhs) {
  double num1=double.parse(lhs);
  double num2=double.parse(rhs);
  double res=0.0;
  if(operator=='+'){
    res=num1+num2;
  }
  else if(operator=='-'){
    res=num1-num2;
  }  else if(operator=='*'){
  res=num1*num2;
  }
  else if(operator=='/'){
  res=num1/num2;
  }
  return res.toString();



}
}
