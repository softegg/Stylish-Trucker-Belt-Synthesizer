#ifndef DEBUG_PRINTF_H
#define DEBUG_PRINTF_H

// printf-style output to any Print (e.g. USBCompositeSerial, which has no printf).
// Kept in a header so the Arduino builder doesn't generate a prototype for it
// at the top of the sketch, ahead of the sketch's own type definitions.
#include <Arduino.h>
#include <stdarg.h>
#include <stdio.h>

inline void DebugPrintfTo(Print &out, const char *format, ...)
{
  char buffer[128];
  va_list args;
  va_start(args, format);
  vsnprintf(buffer, sizeof(buffer), format, args);
  va_end(args);
  out.print(buffer);
}

#endif
