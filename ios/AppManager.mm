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

RCT_EXPORT_METHOD(getSystemLocale:(RCTPromiseResolveBlock)resolve rejecter:(RCTPromiseRejectBlock)reject) {
    @try {
        NSLocale *currentLocale = [NSLocale currentLocale];
        NSDictionary *localeDict = @{
            @"language": [currentLocale objectForKey:NSLocaleLanguageCode] ?: @"",
            @"country": [currentLocale objectForKey:NSLocaleCountryCode] ?: @"",
            @"displayName": [currentLocale localizedStringForLocaleIdentifier:currentLocale.localeIdentifier] ?: @"",
            @"displayLanguage": [currentLocale localizedStringForLanguageCode:[currentLocale objectForKey:NSLocaleLanguageCode]] ?: @"",
            @"displayCountry": [currentLocale localizedStringForCountryCode:[currentLocale objectForKey:NSLocaleCountryCode]] ?: @"",
            @"variant": [currentLocale objectForKey:NSLocaleVariantCode] ?: @"",
            @"script": [currentLocale objectForKey:NSLocaleScriptCode] ?: @"",
            @"tag": currentLocale.localeIdentifier ?: @"",
            @"currencyCode": [currentLocale objectForKey:NSLocaleCurrencyCode] ?: @"",
            @"currencySymbol": [currentLocale objectForKey:NSLocaleCurrencySymbol] ?: @"",
            @"decimalSeparator": [currentLocale objectForKey:NSLocaleDecimalSeparator] ?: @"",
            @"groupingSeparator": [currentLocale objectForKey:NSLocaleGroupingSeparator] ?: @""
        };
        resolve(localeDict);
    } @catch (NSException *exception) {
        reject(@"GET_SYSTEM_LOCALE_ERROR", exception.reason, nil);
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