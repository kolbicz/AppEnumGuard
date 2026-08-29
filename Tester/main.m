#import <UIKit/UIKit.h>
#import <dlfcn.h>
#import <limits.h>

typedef int (*SBSLaunchWithURLFn)(NSString *, NSURL *, NSDictionary *, NSDictionary *, BOOL);

static int QueryBundleIdentifier(NSString *bundleIdentifier) {
    static SBSLaunchWithURLFn launchFunction;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        void *handle = dlopen("/System/Library/PrivateFrameworks/SpringBoardServices.framework/SpringBoardServices",
                             RTLD_NOW | RTLD_LOCAL);
        if (handle != NULL) {
            launchFunction = (SBSLaunchWithURLFn)dlsym(
                handle, "SBSLaunchApplicationWithIdentifierAndURLAndLaunchOptions");
        }
    });

    if (launchFunction == NULL) {
        return INT_MIN;
    }
    return launchFunction(bundleIdentifier, nil, nil, nil, NO);
}

static UIImage *ScaledImageNamed(NSString *name, CGSize size) {
    UIImage *source = [UIImage imageNamed:name];
    if (source == nil) return nil;
    UIGraphicsImageRenderer *renderer = [[UIGraphicsImageRenderer alloc] initWithSize:size];
    return [renderer imageWithActions:^(UIGraphicsImageRendererContext *context) {
        [source drawInRect:(CGRect){ .origin = CGPointZero, .size = size }];
    }];
}

@interface TestViewController : UIViewController
@property(nonatomic, strong) NSArray<UIButton *> *appButtons;
@property(nonatomic, strong) UILabel *resultLabel;
@end

@implementation TestViewController

- (UIButton *)appButtonWithName:(NSString *)name icon:(NSString *)icon tag:(NSInteger)tag {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.tag = tag;
    button.translatesAutoresizingMaskIntoConstraints = NO;
    button.layer.cornerRadius = 16;
    button.layer.borderWidth = 1;
    button.layer.borderColor = UIColor.separatorColor.CGColor;
    button.backgroundColor = UIColor.secondarySystemBackgroundColor;
    button.accessibilityLabel = [NSString stringWithFormat:@"Test %@", name];

    UIButtonConfiguration *configuration = [UIButtonConfiguration plainButtonConfiguration];
    configuration.title = name;
    configuration.image = ScaledImageNamed(icon, CGSizeMake(68, 68));
    configuration.imagePlacement = NSDirectionalRectEdgeTop;
    configuration.imagePadding = 8;
    configuration.baseForegroundColor = UIColor.labelColor;
    configuration.titleTextAttributesTransformer =
        ^NSDictionary<NSAttributedStringKey, id> *(NSDictionary<NSAttributedStringKey, id> *attributes) {
            NSMutableDictionary *updated = [attributes mutableCopy];
            updated[NSFontAttributeName] = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
            return updated;
        };
    button.configuration = configuration;
    [button addTarget:self action:@selector(testSelectedApp:) forControlEvents:UIControlEventTouchUpInside];
    return button;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    UILabel *title = [UILabel new];
    title.text = @"CVE-2025-31207 Test";
    title.font = [UIFont boldSystemFontOfSize:25];
    title.textAlignment = NSTextAlignmentCenter;

    UILabel *instructions = [UILabel new];
    instructions.numberOfLines = 0;
    instructions.textAlignment = NSTextAlignmentCenter;
    instructions.text = @"Tap an app that is installed on this device.";

    UIButton *whatsApp = [self appButtonWithName:@"WhatsApp"
                                             icon:@"AppChoice-WhatsApp"
                                              tag:0];
    UIButton *youTube = [self appButtonWithName:@"YouTube"
                                            icon:@"AppChoice-YouTube"
                                             tag:1];
    UIButton *spotify = [self appButtonWithName:@"Spotify"
                                            icon:@"AppChoice-Spotify"
                                             tag:2];
    UIButton *dopamine = [self appButtonWithName:@"Dopamine"
                                             icon:@"AppChoice-Dopamine"
                                              tag:3];
    UIButton *trollStore = [self appButtonWithName:@"TrollStore"
                                               icon:@"AppChoice-TrollStore"
                                                tag:4];
    UIButton *reddit = [self appButtonWithName:@"Reddit"
                                           icon:@"AppChoice-Reddit"
                                            tag:5];
    self.appButtons = @[whatsApp, youTube, spotify, dopamine, trollStore, reddit];

    UIStackView *firstRow = [[UIStackView alloc] initWithArrangedSubviews:@[
        whatsApp, youTube, spotify
    ]];
    UIStackView *secondRow = [[UIStackView alloc] initWithArrangedSubviews:@[
        dopamine, trollStore, reddit
    ]];
    for (UIStackView *row in @[firstRow, secondRow]) {
        row.axis = UILayoutConstraintAxisHorizontal;
        row.alignment = UIStackViewAlignmentFill;
        row.distribution = UIStackViewDistributionFillEqually;
        row.spacing = 10;
    }
    UIStackView *choiceGrid = [[UIStackView alloc] initWithArrangedSubviews:@[
        firstRow, secondRow
    ]];
    choiceGrid.axis = UILayoutConstraintAxisVertical;
    choiceGrid.distribution = UIStackViewDistributionFillEqually;
    choiceGrid.spacing = 10;

    self.resultLabel = [UILabel new];
    self.resultLabel.numberOfLines = 0;
    self.resultLabel.textAlignment = NSTextAlignmentCenter;
    self.resultLabel.font = [UIFont monospacedSystemFontOfSize:17 weight:UIFontWeightSemibold];
    self.resultLabel.text = @"Select an app to begin";

    UILabel *projectDescription = [UILabel new];
    projectDescription.numberOfLines = 0;
    projectDescription.textAlignment = NSTextAlignmentCenter;
    projectDescription.font = [UIFont systemFontOfSize:13];
    projectDescription.textColor = UIColor.secondaryLabelColor;
    projectDescription.text = @"AppEnumGuard mitigates CVE-2025-31207, which lets sandboxed apps detect other installed applications on vulnerable iOS versions.";

    UIButton *projectLink = [UIButton buttonWithType:UIButtonTypeSystem];
    [projectLink setTitle:@"github.com/kolbicz/AppEnumGuard ↗" forState:UIControlStateNormal];
    projectLink.titleLabel.font = [UIFont systemFontOfSize:14 weight:UIFontWeightSemibold];
    projectLink.accessibilityHint = @"Opens the AppEnumGuard project page";
    [projectLink addTarget:self
                    action:@selector(openProjectPage)
          forControlEvents:UIControlEventTouchUpInside];

    UIStackView *content = [[UIStackView alloc] initWithArrangedSubviews:@[
        title, instructions, choiceGrid, self.resultLabel, projectDescription, projectLink
    ]];
    content.translatesAutoresizingMaskIntoConstraints = NO;
    content.axis = UILayoutConstraintAxisVertical;
    content.spacing = 18;

    UIScrollView *scrollView = [UIScrollView new];
    scrollView.translatesAutoresizingMaskIntoConstraints = NO;
    scrollView.alwaysBounceVertical = NO;
    [scrollView addSubview:content];
    [self.view addSubview:scrollView];

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [scrollView.leadingAnchor constraintEqualToAnchor:safe.leadingAnchor],
        [scrollView.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor],
        [scrollView.topAnchor constraintEqualToAnchor:safe.topAnchor],
        [scrollView.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor],

        [content.leadingAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.leadingAnchor constant:16],
        [content.trailingAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.trailingAnchor constant:-16],
        [content.topAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.topAnchor constant:16],
        [content.bottomAnchor constraintEqualToAnchor:scrollView.contentLayoutGuide.bottomAnchor constant:-16],
        [content.widthAnchor constraintEqualToAnchor:scrollView.frameLayoutGuide.widthAnchor constant:-32],
        [choiceGrid.heightAnchor constraintEqualToConstant:242]
    ]];
}

- (void)testSelectedApp:(UIButton *)sender {
    static NSArray<NSString *> *names;
    static NSArray<NSString *> *bundleIdentifiers;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        names = @[@"WhatsApp", @"YouTube", @"Spotify",
                  @"Dopamine", @"TrollStore", @"Reddit"];
        bundleIdentifiers = @[@"net.whatsapp.WhatsApp",
                              @"com.google.ios.youtube",
                              @"com.spotify.client",
                              @"com.opa334.Dopamine",
                              @"com.opa334.TrollStore",
                              @"com.reddit.Reddit"];
    });

    for (UIButton *button in self.appButtons) {
        BOOL selected = button == sender;
        button.layer.borderWidth = selected ? 2 : 1;
        button.layer.borderColor = selected ? UIColor.systemBlueColor.CGColor
                                            : UIColor.separatorColor.CGColor;
        button.backgroundColor = selected
            ? [UIColor.systemBlueColor colorWithAlphaComponent:0.12]
            : UIColor.secondarySystemBackgroundColor;
    }

    NSString *name = names[sender.tag];
    int targetResult = QueryBundleIdentifier(bundleIdentifiers[sender.tag]);
    int missingResult = QueryBundleIdentifier(@"cz.kolbi.appenumguard.missing.7f0c2d3e");

    if (targetResult == INT_MIN || missingResult == INT_MIN) {
        self.resultLabel.text = @"ERROR\nSpringBoardServices symbol unavailable";
        self.resultLabel.textColor = UIColor.systemOrangeColor;
    } else if (targetResult == 9 && missingResult == 7) {
        self.resultLabel.text = [NSString stringWithFormat:
            @"FAIL\nAppEnumGuard is not installed\n%@ was detected\nTARGET: %d  MISSING: %d",
            name, targetResult, missingResult];
        self.resultLabel.textColor = UIColor.systemRedColor;
    } else if (targetResult == missingResult) {
        self.resultLabel.text = [NSString stringWithFormat:
            @"PASS — no distinction\n%@ cannot be distinguished from a missing app\nTARGET: %d  MISSING: %d",
            name, targetResult, missingResult];
        self.resultLabel.textColor = UIColor.systemGreenColor;
    } else {
        self.resultLabel.text = [NSString stringWithFormat:
            @"PASS\nVulnerable signature not found\nTARGET: %d  MISSING: %d",
            targetResult, missingResult];
        self.resultLabel.textColor = UIColor.systemGreenColor;
    }
}

- (void)openProjectPage {
    NSURL *url = [NSURL URLWithString:@"https://github.com/kolbicz/AppEnumGuard"];
    if (url != nil) {
        [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
    }
}

@end

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property(nonatomic, strong) UIWindow *window;
@end

@implementation AppDelegate
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:UIScreen.mainScreen.bounds];
    self.window.rootViewController = [TestViewController new];
    [self.window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass(AppDelegate.class));
    }
}
