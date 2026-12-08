import 'package:number_generator/models/num_generator_model.dart';
import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  NumberGeneratorModel game = NumberGeneratorModel();
 
  @override
 void initState() {
  super.initState();
  game.generateNumbers();
}
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        title: const Padding(
          padding: EdgeInsets.only(top:8),
          child: Text('Number Generator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),),
        ),
        centerTitle: true,
      ),
      body: Padding(padding: 
      EdgeInsets.all(20),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 125,
                height: 125,
                child: ElevatedButton(onPressed:game.attempts < 10
                ? (){
                  setState(() {
                    game.checkAnswer(game.number1);
                  });
                }
                :null,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
             
               child: Text('${game.number1}',
               style: TextStyle(fontSize: 18),
               ),
              ),
            ),

              const SizedBox(width: 70),

              SizedBox(
                width: 125,
                height: 125,
                child: ElevatedButton(onPressed:game.attempts<10
                ? (){
                  setState(() {
                    game.checkAnswer(game.number2);
                  });
                }
                :null,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ), 
                child: Text('${game.number2}',
                style: TextStyle(fontSize: 18),
                ),
                ),
              )
        ],
          
      ),
      const SizedBox(height: 80),

      Text('Result',
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      ),

      const SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('Correct: ${game.correct}',
          style: TextStyle(
            fontSize: 18,
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
          ),
          Text('Incorrect: ${game.incorrect}',
          style: TextStyle(
            fontSize: 18,
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),)
        ],
      ),

      const SizedBox(height: 25),
      if (game.attempts==10)
      Text(
         game.getResult(),
          style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
       ),
      ),

      const SizedBox(height: 20),
      Text('Attempts: ${game.attempts}/10',
      style: TextStyle(
        fontSize: 17,
      ),
      ),

      SizedBox(height: 25),

      ElevatedButton(onPressed: (){
        setState(() {
          game.resetGame();
        });
      },
       child: Text('Reset',
       style: TextStyle(fontSize: 18),
       ),
       ),

        ],
      ),
      ),
    );
  }
}