import {
  type TurboModule,
  TurboModuleRegistry,
} from 'react-native';

export interface SystemLocale {
  language: string;
  country: string;
  displayName: string;
  displayLanguage: string;
  displayCountry: string;
  iso3Language: string;
  iso3Country: string;
  variant: string;
  script: string;
  tag: string;
}

export interface Spec extends TurboModule {
  restart(reason: string): void;
  restartWithoutReason(): void;
  exitApp(): void;
  getSystemLocale(): Promise<SystemLocale>;
  exitAppWithCode(code: number): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('AppManager');