// GoldScalpingEA.mq5
// Expert Advisor for fast scalping of Gold (XAUUSD)
// Based on MQL5

//--- input parameters
input double RiskPercentage = 1.0;         // Risk percentage per trade
input double MinLotSize = 0.01;              // Minimum lot size
input double MaxLotSize = 10.0;              // Maximum lot size
input double TakeProfit = 50;                 // Take Profit in points
input double StopLoss = 20;                   // Stop Loss in points

//--- global variables
double LotSize;
int lastTicket = 0;
string LogFileName = "GoldScalpingLog.txt";

//--- initialization
int OnInit() {
   // Setup the logging file
   ResetLastError(); 
   if (FileIsExist(LogFileName)) {
      FileDelete(LogFileName);
   }
   Print("Log file created: " + LogFileName);

   // Create your dashboard or initialize any indicators here
   return INIT_SUCCEEDED;
}

//--- the main function
void OnTick() {
   // Calculate lot size based on equity
   LotSize = CalculateLotSize();

   // Trading logic
   if (CanOpenTrade()) {
      OpenTrade();
   }
   // Manage existing trades
   ManageTrades();
}

//--- calculate lot size based on account equity
double CalculateLotSize() {
   double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   double lot = (equity * RiskPercentage / 100) / (StopLoss * Point);

   // Restrict lot size within defined limits
   if (lot < MinLotSize) lot = MinLotSize;
   if (lot > MaxLotSize) lot = MaxLotSize;
   return NormalizeDouble(lot, 2);
}

//--- check if conditions to open a trade are met
bool CanOpenTrade() {
   // Add logic for intelligent entry based on market conditions or indicators
   // Example: check if the price crosses some moving average
   return true; // Placeholder: always true for demo
}

//--- function to open trade
void OpenTrade() {
   double price = SymbolInfoDouble(Symbol(), SYMBOL_BID);
   // Modifying the trade according to your conditions
   lastTicket = OrderSend(Symbol(), OP_BUY, LotSize, price, 3, price - StopLoss * Point, price + TakeProfit * Point);
   if (lastTicket > 0) {
      Print("Trade opened: " + lastTicket);
      LogTrade("Opened trade: " + lastTicket);
   } else {
      Print("Error opening trade: " + GetLastError());
   }
}

//--- function to manage existing trades
void ManageTrades() {
   // Logic to close trades or manage open trades
}

//--- log trade actions
void LogTrade(string message) {
   int fileHandle = FileOpen(LogFileName, FILE_WRITE | FILE_TXT);
   if (fileHandle != INVALID_HANDLE) {
      FileWrite(fileHandle, TimeToString(TimeCurrent(), TIME_DATE | TIME_MINUTES) + " - " + message);
      FileClose(fileHandle);
   } else {
      Print("Error opening log file: " + GetLastError());
   }
}

//--- deinitialization
void OnDeinit(const int reason) {
   // Cleanup code here, if needed
}

//--- main entry point
int OnTester() {
   // Run backtest logic if needed
   return 0;
}