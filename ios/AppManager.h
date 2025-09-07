#import <Foundation/Foundation.h>
#import <React/RCTBridgeModule.h>

#if RCT_NEW_ARCH_ENABLED
#import <AppManagerSpec/AppManagerSpec.h>
#endif

NS_ASSUME_NONNULL_BEGIN

#if RCT_NEW_ARCH_ENABLED
@interface AppManager : NSObject <NativeAppManagerSpec>
#else
@interface AppManager : NSObject <RCTBridgeModule>
#endif

- (void)loadBundleWithReason:(NSString *)reason;




@end

NS_ASSUME_NONNULL_END