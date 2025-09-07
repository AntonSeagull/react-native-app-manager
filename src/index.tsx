import {
  type TurboModule,
  TurboModuleRegistry,
} from 'react-native';

export interface Spec extends TurboModule {

  restart(reason: string): void;
  restartWithoutReason(): void;
  exitApp(): void;
  exitAppWithCode(code: number): void;
}

export default TurboModuleRegistry.getEnforcing<Spec>('AppManager');