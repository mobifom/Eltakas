//
//  AppDelegate.m
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/21/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "AppDelegate.h"
#import "MKStoreManager.h"
#import "Flurry.h"
#include <sqlite3.h>
#import "iRate.h"

@implementation AppDelegate

@synthesize managedObjectContext = _managedObjectContext;
@synthesize managedObjectModel = _managedObjectModel;
@synthesize persistentStoreCoordinator = _persistentStoreCoordinator;
@synthesize navigationController,ipadTemperatureViewController,iphoneContainerController,applicationRef;

+ (void)initialize
{
    //configure iRate
    [iRate sharedInstance].daysUntilPrompt = 5;//5
    [iRate sharedInstance].usesUntilPrompt = 10;//10
    [iRate sharedInstance].previewMode = NO;
    [iRate sharedInstance].useUIAlertControllerIfAvailable = YES;
    
}



void uncaughtExceptionHandler(NSException *exception) {
    [Flurry logError:@"Uncaught" message:@"Crash!" exception:exception];
}


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    
     IS_IPHONE5 = ( fabs( ( double )[ [ UIScreen mainScreen ] bounds ].size.height - ( double )568 ) < DBL_EPSILON );
    
     iosVersion = [[UIDevice currentDevice].systemVersion componentsSeparatedByString:@"."];

    
    
    NSSetUncaughtExceptionHandler(&uncaughtExceptionHandler);
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
    {
        [Flurry startSession:FLURRY_IPHONE_KEY];
        imagesPostfix=@"";
        if (IS_IPHONE5) {
            deviceType = @"IPHONE5";
        }
        else
            deviceType = @"IPHONE";

    }
    else
    {
        [Flurry startSession:FLURRY_IPAD_KEY];
        imagesPostfix=@"_ipad";
        deviceType = @"IPAD";
    }
    
    //initialize user Defaults
     userDefs = [NSUserDefaults standardUserDefaults];


    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    // Override point for customization after application launch.
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];

    
    
    NSDictionary *notificationOptions = [launchOptions objectForKey:UIApplicationLaunchOptionsRemoteNotificationKey];
	if (notificationOptions) {
		notificationUrl = [[notificationOptions objectForKey:@"url"] stringValue];

        [self performSelector:@selector(goToNotificationDetails) withObject:nil afterDelay:1.1];
	}


    
    //define arabic is the default language
    [[NSUserDefaults standardUserDefaults] setObject:[NSArray arrayWithObjects:@"ar", @"en",@"fr", nil] forKey:@"AppleLanguages"];
    
    [MKStoreManager sharedManager];
    //[[MKStoreManager sharedManager]removeAllKeychainData];

    //Internet reachability detection
    [[NSNotificationCenter defaultCenter] addObserver: self selector: @selector(reachabilityChanged:) name: kReachabilityChangedNotification object: nil];
	
	internetReach = [Reachability reachabilityForInternetConnection];
	[internetReach startNotifier];
	
	NetworkStatus netStatus = [internetReach currentReachabilityStatus];
	
    switch (netStatus)
    {
        case NotReachable:
        {
            isOnline= NO;
            break;
        }
        default:
        {
            isOnline= YES;
            break;
        }
    }
    
    //setting in app purashe flags
    if([MKStoreManager isFeaturePurchased:REMOVE_ADS_KEY])
        isAdsDisabled = YES;
    else
        isAdsDisabled = NO;
    
    if([MKStoreManager isFeaturePurchased:OFFLINE_SUPPORT_KEY])
        isOfflineSupport = YES;
    else
        isOfflineSupport = NO;


    [DBManager sharedDBManager].managedObjectContext = self.managedObjectContext;
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
    
        self.iphoneContainerController = [[IphoneContainerController alloc]init];
        self.navigationController = [[UINavigationController alloc] initWithRootViewController:iphoneContainerController];
        self.ipadTemperatureViewController = nil;
    }else
    {
        ipadTemperatureViewController = [[IpadTemperatureViewController alloc ]init];
        self.navigationController = [[UINavigationController alloc] initWithRootViewController:ipadTemperatureViewController];
        self.iphoneContainerController = nil;
    }

    
    
    
    self.window.rootViewController = self.navigationController;

	applicationRef = application;
    
    //to display interstitial after 30 seconds
    dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, delayInSeconds * NSEC_PER_SEC);
    dispatch_after(popTime, dispatch_get_main_queue(), ^(void){
        if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
            
            [iphoneContainerController initializeInterstitial];
            
        }else
        {
            [ipadTemperatureViewController initializeInterstitial];
        }

    });

    [self displayApplicationScreens];
	////////////
    
    return YES;
}
-(void)displayApplicationScreens
{
	
    self.window.rootViewController = self.navigationController;
	
    // Let the device know we want to receive push notifications
    [[UIApplication sharedApplication]	 registerForRemoteNotificationTypes:
     (UIRemoteNotificationTypeAlert |	  UIRemoteNotificationTypeBadge |	  UIRemoteNotificationTypeSound)];

    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 7) {
        
		[applicationRef setStatusBarStyle:UIStatusBarStyleBlackOpaque];
		[applicationRef setStatusBarHidden:NO];
        self.window.clipsToBounds =YES;
        
        self.window.frame =  CGRectMake(0,20,self.window.frame.size.width,self.window.frame.size.height-20);
    }
	
	
	
	
}

//Push Notification Handling

- (void)application:(UIApplication*)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData*)deviceToken
{
	NSLog(@"My token is: %@", deviceToken);
    //
   NSString *pushNotificationToken = [[[NSString stringWithFormat:@"%@", deviceToken] stringByReplacingOccurrencesOfString:@"<" withString:@""]
                              stringByReplacingOccurrencesOfString:@">" withString:@""];

    [self.navigationController saveDeviceOnServer:pushNotificationToken];

   //send push notiifcation to server
}

- (void)application:(UIApplication*)application didFailToRegisterForRemoteNotificationsWithError:(NSError*)error
{
	NSLog(@"Failed to get token, error: %@", error);
}

- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo {
    
    for (id key in userInfo) {
        NSLog(@"key: %@, value: %@", key, [userInfo objectForKey:key]);
    }
    notificationUrl = [userInfo objectForKey:@"url"];

    UIAlertView *alert = [[UIAlertView alloc] initWithTitle: [userInfo objectForKey:@"headline"]
														message:[NSString stringWithFormat:@"%@", [[userInfo objectForKey:@"aps"] objectForKey:@"alert"]]
													   delegate:self
											  cancelButtonTitle:@"Close"
											  otherButtonTitles:@"View", nil];
		[alert show];
	}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex {
	if (buttonIndex != alertView.cancelButtonIndex) {
		[self goToNotificationDetails];
	}
}


- (void) goToNotificationDetails {
// handling open the app store
    NSLog(@"Current Url is %@",notificationUrl);
}


//my new methods

- (void) reachabilityChanged: (NSNotification* )note
{
    Reachability* curReach = [note object];
    NSParameterAssert([curReach isKindOfClass: [Reachability class]]);
    
    NetworkStatus netStatus = [curReach currentReachabilityStatus];
    isOnline= [curReach connectionRequired];
    
    switch (netStatus)
    {
        case NotReachable:
        {
            isOnline= NO;
            break;
        }
            
        case ReachableViaWWAN:
        {
            isOnline= YES;
            break;
        }
        case ReachableViaWiFi:
        {
            isOnline= YES;
            break;
        }
    }
}


- (void)applicationWillResignActive:(UIApplication *)application
{
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later. 
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Saves changes in the application's managed object context before the application terminates.
    [self saveContext];
}

- (void)saveContext
{
    NSError *error = nil;
    NSManagedObjectContext *managedObjectContext = self.managedObjectContext;
    if (managedObjectContext != nil) {
        if ([managedObjectContext hasChanges] && ![managedObjectContext save:&error]) {
             // Replace this implementation with code to handle the error appropriately.
             // abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development. 
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            abort();
        } 
    }
}

#pragma mark - Core Data stack

// Returns the managed object context for the application.
// If the context doesn't already exist, it is created and bound to the persistent store coordinator for the application.
- (NSManagedObjectContext *)managedObjectContext
{
    if (_managedObjectContext != nil) {
        return _managedObjectContext;
    }
    
    NSPersistentStoreCoordinator *coordinator = [self persistentStoreCoordinator];
    if (coordinator != nil) {
        _managedObjectContext = [[NSManagedObjectContext alloc] init];
        [_managedObjectContext setPersistentStoreCoordinator:coordinator];
    }
    return _managedObjectContext;
}

// Returns the managed object model for the application.
// If the model doesn't already exist, it is created from the application's model.
- (NSManagedObjectModel *)managedObjectModel
{
    if (_managedObjectModel != nil) {
        return _managedObjectModel;
    }
    NSURL *modelURL = [[NSBundle mainBundle] URLForResource:@"NewWeather" withExtension:@"momd"];
    _managedObjectModel = [[NSManagedObjectModel alloc] initWithContentsOfURL:modelURL];
    return _managedObjectModel;
}

// Returns the persistent store coordinator for the application.
// If the coordinator doesn't already exist, it is created and the application's store added to it.
- (NSPersistentStoreCoordinator *)persistentStoreCoordinator
{
    if (_persistentStoreCoordinator != nil) {
        return _persistentStoreCoordinator;
    }
    
    
    NSURL *storeURL = [[self applicationDocumentsDirectory] URLByAppendingPathComponent:@"NewEltakas.sqlite"];
    
    NSString *storePath = [storeURL path];
    
    NSFileManager *fileManager = [NSFileManager defaultManager];
    
    
    
	if (![fileManager fileExistsAtPath:storePath]) {
		
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"Eltakas3.1.0"];

        
		NSString *defaultStorePath = [[NSBundle mainBundle] pathForResource:@"NewEltakas" ofType:@"sqlite"];
		
		if (defaultStorePath) {
            [fileManager copyItemAtPath:defaultStorePath toPath:storePath error:NULL];
		}
	} else if(![[NSUserDefaults standardUserDefaults] boolForKey:@"Eltakas3.1.0"])
    {
        [self updateCityMaxPK:storePath];
        [[NSUserDefaults standardUserDefaults] setBool:YES forKey:@"Eltakas3.1.0"];
    }
    
    NSError *error = nil;
    _persistentStoreCoordinator = [[NSPersistentStoreCoordinator alloc] initWithManagedObjectModel:[self managedObjectModel]];
    if (![_persistentStoreCoordinator addPersistentStoreWithType:NSSQLiteStoreType configuration:nil URL:storeURL options:nil error:&error])
    {
        /*
         Replace this implementation with code to handle the error appropriately.
         
         abort() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
         
         Typical reasons for an error here include:
         * The persistent store is not accessible;
         * The schema for the persistent store is incompatible with current managed object model.
         Check the error message to determine what the actual problem was.
         
         
         If the persistent store is not accessible, there is typically something wrong with the file path. Often, a file URL is pointing into the application's resources directory instead of a writeable directory.
         
         If you encounter schema incompatibility errors during development, you can reduce their frequency by:
         * Simply deleting the existing store:
         [[NSFileManager defaultManager] removeItemAtURL:storeURL error:nil]
         
         * Performing automatic lightweight migration by passing the following dictionary as the options parameter:
         [NSDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithBool:YES], NSMigratePersistentStoresAutomaticallyOption, [NSNumber numberWithBool:YES], NSInferMappingModelAutomaticallyOption, nil];
         
         Lightweight migration will only work for a limited set of schema changes; consult "Core Data Model Versioning and Data Migration Programming Guide" for details.
         
         */
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
        abort();
    }
    
    return _persistentStoreCoordinator;
}


#pragma mark GADRequest generation



-(void)updateCityMaxPK: (NSString*)dbPath
{
    
    // Setup the database object
	sqlite3 *currentDatabase;
    
	// Open the database from the users filessytem
        if(sqlite3_open([dbPath UTF8String], &currentDatabase) == SQLITE_OK)
        {
            // Setup the SQL Statement and compile it for faster access
            sqlite3_stmt *updateCompiledStatement;
                // Loop through the results and add them to the feeds array
                    
                    
                    const char *update_stmt = "update  Z_PRIMARYKEY set Z_MAX =2200 where Z_ENT =1 ";
                    
                  int rs =   sqlite3_prepare_v2(currentDatabase, update_stmt, -1, &updateCompiledStatement, NULL);
            
            sqlite3_step(updateCompiledStatement);

            NSLog(@"affected = %d",rs);
                
                sqlite3_finalize(updateCompiledStatement);
                sqlite3_close(currentDatabase);
        }
    }


#pragma mark - Application's Documents directory

// Returns the URL to the application's Documents directory.
- (NSURL *)applicationDocumentsDirectory
{
    return [[[NSFileManager defaultManager] URLsForDirectory:NSDocumentDirectory inDomains:NSUserDomainMask] lastObject];
}

@end
