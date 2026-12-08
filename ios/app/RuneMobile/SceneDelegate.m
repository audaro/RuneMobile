#import "SceneDelegate.h"
#import "ViewController.h"
#import "RMGameSettings.h"

// Reuse the live controller across scene reconnections; a fresh one would start a second JVM.
static __weak ViewController *sLiveController;

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    ViewController *vc = sLiveController;
    if (!vc) {
        vc = [[ViewController alloc] init];
        sLiveController = vc;
    }
    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];
    // Screen: Auto turns the window with the phone by the motion sensor, once the app is in front.
    [RMGameSettings followPhone];
}

@end
