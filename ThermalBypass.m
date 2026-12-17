#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

__attribute__((constructor)) static void thermalBypassInit(void) {
    Method thermalM = class_getInstanceMethod([NSProcessInfo class], @selector(thermalState));
    if (thermalM) {
        method_setImplementation(thermalM, imp_implementationWithBlock(^NSInteger(id self) {
            return 0;
        }));
    }

    Method fpsM = class_getInstanceMethod([UIScreen class], @selector(maximumFramesPerSecond));
    if (fpsM) {
        method_setImplementation(fpsM, imp_implementationWithBlock(^NSInteger(id self) {
            return 120;
        }));
    }
}
