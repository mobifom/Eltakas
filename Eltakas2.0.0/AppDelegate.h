//
//  AppDelegate.h
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/21/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Reachability.h"
#import"IpadTemperatureViewController.h"
#import "IphoneContainerController.h"


@interface AppDelegate : UIResponder <UIApplicationDelegate>
{
UINavigationController *navigationController;
	Reachability* internetReach;
    IpadTemperatureViewController *ipadTemperatureViewController;
    IphoneContainerController *iphoneContainerController;
    NSString *notificationUrl;
}

@property (strong, nonatomic) UINavigationController *navigationController;

@property (strong, nonatomic) UIWindow *window;

@property (readonly, strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (readonly, strong, nonatomic) NSManagedObjectModel *managedObjectModel;
@property (readonly, strong, nonatomic) NSPersistentStoreCoordinator *persistentStoreCoordinator;
@property (strong, nonatomic) IpadTemperatureViewController *ipadTemperatureViewController;
@property (strong, nonatomic) IphoneContainerController *iphoneContainerController;

@property (strong, nonatomic)UIApplication *applicationRef;

@property(nonatomic, readonly) NSString *interstitialAdUnitID;


- (void)saveContext;
- (NSURL *)applicationDocumentsDirectory;
- (void) reachabilityChanged: (NSNotification* )note;

- (void) goToNotificationDetails ;

void uncaughtExceptionHandler(NSException *exception);

@end
