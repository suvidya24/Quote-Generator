import 'package:flutter/material.dart';
import 'dart:math';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {

  int currentIndex = 0;

  final List<Map<String, String>> _quotes = [

  {"quote": "You are stronger than you think.", "author": "A.A. Milne"},
  {"quote": "This too shall pass.", "author": "Persian Proverb"},
  {"quote": "Fall seven times, stand up eight.", "author": "Japanese Proverb"},
  {"quote": "Do what you can, with what you have, where you are.", "author": "Theodore Roosevelt"},
  {"quote": "Hardships often prepare ordinary people for an extraordinary destiny.", "author": "C.S. Lewis"},
  {"quote": "Turn your wounds into wisdom.", "author": "Oprah Winfrey"},
  {"quote": "The best way out is always through.", "author": "Robert Frost"},
  {"quote": "In the middle of difficulty lies opportunity.", "author": "Albert Einstein"},
  {"quote": "You never fail until you stop trying.", "author": "Albert Einstein"},
  {"quote": "Although the world is full of suffering, it is also full of the overcoming of it.", "author": "Helen Keller"},

  {"quote": "Keep going. Everything you need will come to you at the perfect time.", "author": "Unknown"},
  {"quote": "What lies behind us and what lies before us are tiny matters compared to what lies within us.", "author": "Ralph Waldo Emerson"},
  {"quote": "It always seems impossible until it’s done.", "author": "Nelson Mandela"},
  {"quote": "Start where you are. Use what you have. Do what you can.", "author": "Arthur Ashe"},
  {"quote": "Rock bottom became the solid foundation on which I rebuilt my life.", "author": "J.K. Rowling"},
  {"quote": "No one can make you feel inferior without your consent.", "author": "Eleanor Roosevelt"},
  {"quote": "You yourself, as much as anybody in the entire universe, deserve your love and affection.", "author": "Buddha"},
  {"quote": "Difficult roads often lead to beautiful destinations.", "author": "Zig Ziglar"},
  {"quote": "Do not let what you cannot do interfere with what you can do.", "author": "John Wooden"},
  {"quote": "Act as if what you do makes a difference. It does.", "author": "William James"},

  {"quote": "Success is not final, failure is not fatal: it is the courage to continue that counts.", "author": "Winston Churchill"},
  {"quote": "Our greatest glory is not in never falling, but in rising every time we fall.", "author": "Confucius"},
  {"quote": "Believe you can and you're halfway there.", "author": "Theodore Roosevelt"},
  {"quote": "You miss 100% of the shots you don’t take.", "author": "Wayne Gretzky"},
  {"quote": "Try to be a rainbow in someone else’s cloud.", "author": "Maya Angelou"},
  {"quote": "Happiness can be found even in the darkest of times, if one only remembers to turn on the light.", "author": "J.K. Rowling"},
  {"quote": "Where there is hope, there is life.", "author": "Anne Frank"},
  {"quote": "Your present circumstances don’t determine where you can go; they merely determine where you start.", "author": "Nido Qubein"},
  {"quote": "With the new day comes new strength and new thoughts.", "author": "Eleanor Roosevelt"},
  {"quote": "The only way to achieve the impossible is to believe it is possible.", "author": "Charles Kingsleigh"},

  {"quote": "Love yourself first and everything else falls into line.", "author": "Lucille Ball"},
  {"quote": "You are enough just as you are.", "author": "Meghan Markle"},
  {"quote": "Don’t let yesterday take up too much of today.", "author": "Will Rogers"},
  {"quote": "Be yourself; everyone else is already taken.", "author": "Oscar Wilde"},
  {"quote": "To love oneself is the beginning of a lifelong romance.", "author": "Oscar Wilde"},
  {"quote": "Never regret anything that made you smile.", "author": "Mark Twain"},
  {"quote": "If you’re going through hell, keep going.", "author": "Winston Churchill"},
  {"quote": "The only limit to our realization of tomorrow is our doubts of today.", "author": "Franklin D. Roosevelt"},
  {"quote": "Your life does not get better by chance, it gets better by change.", "author": "Jim Rohn"},
  {"quote": "Every day may not be good, but there is something good in every day.", "author": "Alice Morse Earle"},

  {"quote": "Do not wait for the perfect time and place to enter, for you are already onstage.", "author": "Unknown"},
  {"quote": "You don’t have to control your thoughts. You just have to stop letting them control you.", "author": "Dan Millman"},
  {"quote": "The pain you feel today is the strength you feel tomorrow.", "author": "Unknown"},
  {"quote": "It’s not whether you get knocked down, it’s whether you get up.", "author": "Vince Lombardi"},
  {"quote": "Failure is simply the opportunity to begin again, this time more intelligently.", "author": "Henry Ford"},
  {"quote": "There is hope, even when your brain tells you there isn’t.", "author": "John Green"},
  {"quote": "Stars can’t shine without darkness.", "author": "D.H. Sidebottom"},
  {"quote": "You are not a drop in the ocean. You are the entire ocean in a drop.", "author": "Rumi"},
  {"quote": "Healing takes time, and asking for help is a courageous step.", "author": "Mariska Hargitay"},
  {"quote": "Keep your face always toward the sunshine—and shadows will fall behind you.", "author": "Walt Whitman"}



  ];

  var random = Random();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 137, 138, 139),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Center(
          child: Text(
              'Random Quote Generator',
              style: TextStyle(color:Colors.white, fontWeight:FontWeight.bold),
          ),
        ),
      ),

      body : Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              ' "${_quotes[currentIndex]["quote"]!}" ',
              style: TextStyle(
                color: Colors.black, fontSize:28,
                fontStyle: FontStyle.italic,
            ), 
            ), 

            const SizedBox(height: 20),

            Text(
              " - ${_quotes[currentIndex]["author"]!}",
              style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            //Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),//style

              onPressed: (){
                setState((){
                  // logic
                  currentIndex = random.nextInt(_quotes.length);
                });
              },
              child:const Text("Inspired Me"),
            ), //elevated button
          ],
        ), //column
        )

      ), //padding
    ); //scaffold
  }
}
