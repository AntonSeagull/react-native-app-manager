#import "AppManager.h"
#import <React/RCTBridgeModule.h>
#import <React/RCTReloadCommand.h>
#import <UIKit/UIKit.h>

@implementation AppManager

RCT_EXPORT_MODULE()



RCT_EXPORT_METHOD(restart:(NSString *)reason) {
    if ([NSThread isMainThread]) {
        [self loadBundleWithReason:reason];
    } else {
        dispatch_sync(dispatch_get_main_queue(), ^{
            [self loadBundleWithReason:reason];
        });
    }
}

RCT_EXPORT_METHOD(restartWithoutReason) {
    [self restart:@""];
}

- (void)loadBundleWithReason:(NSString *)reason {
    RCTTriggerReloadCommandListeners([NSString stringWithFormat:@"react-native-app-manager: Restart - %@", reason]);
}


RCT_EXPORT_METHOD(exitApp) {
    exit(0);
}

RCT_EXPORT_METHOD(exitAppWithCode:(NSInteger)code) {
    exit((int)code);
}


- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeAppManagerSpecJSI>(params);
}



@end