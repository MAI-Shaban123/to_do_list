import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({Key? key}) : super(key: key);

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  list q1 = quote.quotes;
  list q2 = quote.quotes.sort(a.(a,)=> a.text.com)
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          " Quotes App",
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xff59168B)),
        ),
        centerTitle: true,
        actions: [
          InkWell(
              onTap: () {},
              child: Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: Color(0xffF3E8FF),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.local_offer_outlined,
                  color: Color(0xff8200DB),
                ),
              )),
        ],
      ),
      Padding: const EdgeInsets.all(15.98),
      body: Listview.separated(
        itemBuilder: (context, index) => quoteitem(Quote.Quotes[index]),
        separatorBuilder: (context, index) => sizedBox(
          height: 15.98,
        ),
        itemcount: Quote.Quotes.length,
      ),
    );
  }
}

class GoogleFonts {}
