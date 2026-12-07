#import "AppDelegate.h"
#import "RMGameSettings.h"

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Seed the screenshot (📷) control as pinned on a fresh install so manual capture is one tap out of the box,
    // matching Android's always-present camera launcher tile. registerDefaults only supplies this while the key
    // is unset, so anyone who has already customized their pinned controls (or later unpins it) keeps their choice.
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{@"pinnedControls" : @[ @"screenshot" ]}];
    // RMGameSettings reads the phone's orientation when Auto is picked (applyOrientationToWindow:).
    [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications];
    // The window belongs to the scene now (SceneDelegate creates it from the window scene).
    return YES;
}

// The window belongs to the scene; this just names the scene configuration for new sessions.
- (UISceneConfiguration *)application:(UIApplication *)application
    configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession
                                   options:(UISceneConnectionOptions *)options {
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}

// Settings > Game settings > Screen: landscape, portrait, or Auto (either). The game resizes its canvas when the window
// turns. This replaces Info.plist's landscape-only list, which still covers the launch screen.
- (UIInterfaceOrientationMask)application:(UIApplication *)application
    supportedInterfaceOrientationsForWindow:(UIWindow *)window {
    return [RMGameSettings orientationMask];
}

@end
