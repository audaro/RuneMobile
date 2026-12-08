#import <UIKit/UIKit.h>

// Scene lifecycle (iOS 13+): the window belongs to the scene, not the app delegate.
@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>
@property (nonatomic, strong) UIWindow *window;
@end
