import 'package:flutter/material.dart';

Widget quoteitem(quote.q){
  return Container(
           // height: 135.94668579101562,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 10),
                    blurRadius: 15,
                    spreadRadius: -3,
                    color: Colors.black.withOpacity(0.10),
                  ),
                ]),
            child: Column(children: [
              Row(
                children: [
                  Padding:(EdgeInsets.all(10.0)),
                  child:Text(
                    q.category,
                    textAlign : TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: q.category == 'Motivational'
                        ? Color(0xff1447E6)
                        : q.category == 'Life'
                            ? Color(0xffC6005C)
                            : q.category == 'Inspirational'
                                ? Color(0xff8200DB)
                                : q.category == 'Success'?
                                 Color(0xff008236):
                                  Color(0xffBB4D00),
                      ), 
                      // GoogleFonts
                      ),      
                ],
              ),
              Text(
                quote.q,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff9810FA)),
              )
            ]))
}