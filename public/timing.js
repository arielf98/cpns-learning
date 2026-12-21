export const format = { TWK: 30, TIU: 35, TKP: 45 };
export const subtestMinutes = { TWK: 27, TIU: 32, TKP: 41 };

export function practiceDurationMs(category, count) {
  // Round once for the whole set so a full subtest keeps its exact duration.
  return Math.round(count * subtestMinutes[category] * 60 / format[category]) * 1000;
}
