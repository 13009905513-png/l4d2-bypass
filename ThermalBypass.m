typedef void *id;
typedef void *SEL;
typedef void *IMP;
typedef void *Method;
typedef void *Class;

extern Class objc_getClass(const char *name);
extern SEL sel_registerName(const char *name);
extern Method class_getInstanceMethod(Class cls, SEL name);
extern IMP method_setImplementation(Method m, IMP imp);

static long fake_thermalState(id self, SEL _cmd) {
    return 0;
}

static long fake_maxFPS(id self, SEL _cmd) {
    return 120;
}

__attribute__((constructor)) static void init_bypass(void) {
    Class pi = objc_getClass("NSProcessInfo");
    if (pi) {
        Method m = class_getInstanceMethod(pi, sel_registerName("thermalState"));
        if (m) method_setImplementation(m, (IMP)fake_thermalState);
    }

    Class screen = objc_getClass("UIScreen");
    if (screen) {
        Method m = class_getInstanceMethod(screen, sel_registerName("maximumFramesPerSecond"));
        if (m) method_setImplementation(m, (IMP)fake_maxFPS);
    }
}
