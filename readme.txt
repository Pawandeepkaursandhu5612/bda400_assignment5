BDA400 Assignment 5
Technical Analysis using R
Development Phase

Student Name: Pawandeep Kaur Sandhu

HOW TO RUN THE ASSIGNMENT

1. Open the BDA400 Assignment project in RStudio.

2. Make sure all R script files and stock_data.csv are in
   the same project folder.

3. Open main.R.

4. Run main.R using the Source button.

5. The program loads the technical-analysis functions:
   SMA
   EMA
   MACD
   Standard Deviation
   Linear Regression
   RSI
   Stochastic RSI
   Crossover
   Crossunder

6. The program loads the Tesla historical stock data from
   stock_data.csv.

7. The program applies the technical indicators to the
   Tesla closing-price data.

8. The program creates Buy, Sell and Hold trading signals.

9. The program also creates filtered data and a final
   technical-analysis table.


FILES INCLUDED

sma.R
ema.R
macd.R
stdev.R
linreg.R
rsi.R
stoch_rsi.R
crossover.R
crossunder.R
main.R
stock_data.csv
README.txt
Assignment5_Explanation.docx
Cover_Page.docx


DATASET

The stock dataset used for this assignment is Tesla (TSLA)
historical stock data.

The dataset contains:
Date
Open
High
Low
Close
Volume


TECHNICAL ANALYSIS

The indicator functions were implemented using standard
R/core functions rather than an external technical-analysis
library.


OUTPUT

The main.R file produces the calculated technical indicators,
filtered results and trading signals in the RStudio Console.