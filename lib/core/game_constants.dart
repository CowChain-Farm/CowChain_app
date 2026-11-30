// ignore_for_file: constant_identifier_names

/// Game timing constants shared by the cow cards and feeding reminders.
library;

/// Number of seconds in one day.
const int SECONDS_IN_24_HOURS = 86400;

/// 24 hours expressed in microseconds since epoch, used for expiry comparisons.
const int COW_LIFE_TIME_WITHOUT_FEED = 86400000000;
