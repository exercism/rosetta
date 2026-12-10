NB. A year is a leap year if it divides by 4,
NB. but not by 100, unless it divides by 400.
leapYear=: [: -.@-:/ 0 = 4 100 400&| NB. An odd number of these divide y.
