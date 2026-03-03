// Configuration file for Expert Advisor (EA)

// Adjustable Parameters
input double RiskPercentage = 1.0;         // Risk percentage per trade
input double ProfitTarget = 100.0;          // Target profit in currency units
input double StopLoss = 50.0;               // Stop loss in currency units
input bool UseEquityCompounding = true;     // Enable or disable equity-based compounding
input double CompoundingFactor = 1.5;       // Factor used for compounding the equity

// Dynamic Risk Settings
input double MaxDrawdown = 20.0;            // Maximum allowed drawdown in percentage
input double MinEquity = 1000;              // Minimum equity to keep trading

// Profit Targets
input double DailyProfitTarget = 50.0;      // Daily profit target in currency units
input bool ResetDailyTargets = true;         // Reset daily targets each day

// Stop Loss Rules
input double TrailingStopLoss = 20.0;       // Trailing stop loss in currency units
input bool UseFixedStopLoss = false;         // Use fixed stop loss rules

// Equity-based Compounding Logic
input double CompoundingStep = 10.0;         // Step for equity-based compounding