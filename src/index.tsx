import type { SystemLocale } from './NativeAppManager';
import AppManager from './NativeAppManager';

export function restart(reason: string = ''): void {
  if (reason) {
    AppManager.restart(reason);
  } else {
    AppManager.restartWithoutReason();
  }
}

export function restartWithoutReason(): void {
  AppManager.restartWithoutReason();
}

export function exitApp(): void {
  AppManager.exitApp();
}

export function exitAppWithCode(code: number = 0): void {
  AppManager.exitAppWithCode(code);
}



// NEW: Get system locale
export function getSystemLocale(): Promise<SystemLocale> {
  return AppManager.getSystemLocale();
}



// Экспорт по умолчанию со всеми методами
export default {


  restart,
  restartWithoutReason,
  exitApp,
  exitAppWithCode,

  getSystemLocale,

};