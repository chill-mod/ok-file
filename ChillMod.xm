// ChillMod.xm - Theos tweak: icon tròn nổi + menu nhỏ (Thông báo + Telegram)
#import <UIKit/UIKit.h>

static NSString *const kIconB64 = @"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";

@interface ChillWindow : UIWindow
@end
@implementation ChillWindow
// Chỉ nhận chạm ở icon/menu, còn lại cho xuyên xuống game/app
- (UIView *)hitTest:(CGPoint)p withEvent:(UIEvent *)e {
    UIView *v = [super hitTest:p withEvent:e];
    return (v == self || v == self.rootViewController.view) ? nil : v;
}
@end

static ChillWindow *gWin;

// Kích thước icon: 26 (khớp với dylib, bán kính = 13)
static const CGFloat kIconSize = 26;
static const CGFloat kIconHalf = kIconSize / 2;

// Lấy view controller của app gốc (bỏ qua window của tweak)
static UIViewController *ChillAppVC(void) {
    for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
        if (![s isKindOfClass:UIWindowScene.class]) continue;
        for (UIWindow *w in ((UIWindowScene *)s).windows) {
            if (w == (UIWindow *)gWin || !w.rootViewController) continue;
            if (w.windowLevel > UIWindowLevelNormal + 1) continue;
            UIViewController *vc = w.rootViewController;
            while (vc.presentedViewController && !vc.presentedViewController.isBeingDismissed)
                vc = vc.presentedViewController;
            return vc;
        }
    }
    return nil;
}

// Dự phòng: đọc hướng từ Info.plist của app
static UIInterfaceOrientationMask ChillPlistMask(void) {
    NSArray *arr = NSBundle.mainBundle.infoDictionary[@"UISupportedInterfaceOrientations"];
    UIInterfaceOrientationMask m = 0;
    for (NSString *o in arr) {
        if ([o isEqualToString:@"UIInterfaceOrientationPortrait"]) m |= UIInterfaceOrientationMaskPortrait;
        else if ([o isEqualToString:@"UIInterfaceOrientationPortraitUpsideDown"]) m |= UIInterfaceOrientationMaskPortraitUpsideDown;
        else if ([o isEqualToString:@"UIInterfaceOrientationLandscapeLeft"]) m |= UIInterfaceOrientationMaskLandscapeLeft;
        else if ([o isEqualToString:@"UIInterfaceOrientationLandscapeRight"]) m |= UIInterfaceOrientationMaskLandscapeRight;
    }
    return m ? m : UIInterfaceOrientationMaskAll;
}

@interface ChillVC : UIViewController
@property (nonatomic, strong) UIButton *icon;
@property (nonatomic, strong) UIView *menu;
@end

@implementation ChillVC

// Theo đúng hướng của app gốc (app ngang thì giữ ngang)
- (BOOL)shouldAutorotate {
    UIViewController *vc = ChillAppVC();
    return vc ? vc.shouldAutorotate : YES;
}

- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
    UIViewController *vc = ChillAppVC();
    if (vc) return vc.supportedInterfaceOrientations;
    return ChillPlistMask();
}

- (UIInterfaceOrientation)preferredInterfaceOrientationForPresentation {
    UIViewController *vc = ChillAppVC();
    return vc ? vc.preferredInterfaceOrientationForPresentation : UIInterfaceOrientationPortrait;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    // Icon tròn
    NSData *d = [[NSData alloc] initWithBase64EncodedString:kIconB64 options:0];
    UIImage *img = [UIImage imageWithData:d];
    self.icon = [UIButton buttonWithType:UIButtonTypeCustom];
    self.icon.frame = CGRectMake(20, 140, kIconSize, kIconSize);
    [self.icon setBackgroundImage:img forState:UIControlStateNormal];
    self.icon.layer.cornerRadius = kIconHalf;
    self.icon.clipsToBounds = YES;
    self.icon.layer.borderWidth = 2;
    self.icon.layer.borderColor = UIColor.whiteColor.CGColor;
    [self.icon addTarget:self action:@selector(toggleMenu) forControlEvents:UIControlEventTouchUpInside];
    [self.icon addGestureRecognizer:[[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(drag:)]];
    [self.view addSubview:self.icon];

    // Menu nhỏ gọn
    self.menu = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 160, 100)];
    self.menu.backgroundColor = [UIColor colorWithWhite:0.08 alpha:0.92];
    self.menu.layer.cornerRadius = 14;
    self.menu.hidden = YES;
    [self.menu addSubview:[self btn:@"Admin Chill•Mod" y:10 sel:@selector(notify)]];
    [self.menu addSubview:[self btn:@"Telegram" y:54 sel:@selector(openTelegram)]];
    [self.view addSubview:self.menu];
}

- (void)viewWillTransitionToSize:(CGSize)size
       withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)c {
    [super viewWillTransitionToSize:size withTransitionCoordinator:c];
    [c animateAlongsideTransition:nil completion:^(id ctx) {
        UIWindow *w = self.view.window;
        if (w.windowScene) w.frame = w.windowScene.coordinateSpace.bounds;
    }];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect vb = self.view.bounds;
    CGPoint c = self.icon.center;
    c.x = MIN(MAX(c.x, kIconHalf), vb.size.width - kIconHalf);
    c.y = MIN(MAX(c.y, kIconHalf), vb.size.height - kIconHalf);
    self.icon.center = c;
    if (!self.menu.hidden) [self placeMenu];
}

- (UIButton *)btn:(NSString *)t y:(CGFloat)y sel:(SEL)s {
    UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
    b.frame = CGRectMake(10, y, 140, 36);
    b.backgroundColor = [UIColor colorWithWhite:1 alpha:0.15];
    b.layer.cornerRadius = 10;
    b.titleLabel.font = [UIFont boldSystemFontOfSize:14];
    [b setTitle:t forState:UIControlStateNormal];
    [b setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [b addTarget:self action:s forControlEvents:UIControlEventTouchUpInside];
    return b;
}

- (void)placeMenu {
    CGRect f = self.icon.frame, vb = self.view.bounds;
    CGFloat x = MIN(MAX(f.origin.x, 8), vb.size.width - 168);
    CGFloat y = CGRectGetMaxY(f) + 8;
    if (y + 100 > vb.size.height - 8) y = f.origin.y - 108;
    y = MAX(y, 8);
    self.menu.frame = CGRectMake(x, y, 160, 100);
}

- (void)toggleMenu {
    [self placeMenu];
    self.menu.hidden = !self.menu.hidden;
}

- (void)drag:(UIPanGestureRecognizer *)g {
    CGPoint t = [g translationInView:self.view];
    CGRect vb = self.view.bounds;
    CGPoint c = CGPointMake(self.icon.center.x + t.x, self.icon.center.y + t.y);
    c.x = MIN(MAX(c.x, kIconHalf), vb.size.width - kIconHalf);
    c.y = MIN(MAX(c.y, kIconHalf), vb.size.height - kIconHalf);
    self.icon.center = c;
    [g setTranslation:CGPointZero inView:self.view];
    if (!self.menu.hidden) [self placeMenu];
}

- (void)notify {
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"Admin Chill•Mod"
                                                               message:@"Chào mừng bạn!"
                                                        preferredStyle:UIAlertControllerStyleAlert];
    [a addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:a animated:YES completion:nil];
}

- (void)openTelegram {
    [UIApplication.sharedApplication openURL:[NSURL URLWithString:@"https://t.me/share_ioss"]
                                     options:@{} completionHandler:nil];
}
@end

static void ShowChill(void) {
    UIWindowScene *scene = nil;
    for (UIScene *s in UIApplication.sharedApplication.connectedScenes)
        if ([s isKindOfClass:UIWindowScene.class]) { scene = (UIWindowScene *)s; break; }
    if (!scene) return;
    gWin = [[ChillWindow alloc] initWithWindowScene:scene];
    gWin.frame = scene.coordinateSpace.bounds;
    gWin.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    gWin.windowLevel = UIWindowLevelAlert + 100;   // luôn nằm trên cùng
    gWin.backgroundColor = UIColor.clearColor;
    gWin.rootViewController = [ChillVC new];
    gWin.hidden = NO;
}

%ctor {
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
        object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *n) {
        if (!gWin) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC),
                                  dispatch_get_main_queue(), ^{ if (!gWin) ShowChill(); });
    }];
}
