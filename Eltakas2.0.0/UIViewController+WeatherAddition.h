//
//  UIViewController+MapsAddition.h
//  ArabicMaps
//
//  Created by Mohamed Hamdi on 4/14/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
#import "CustomTabBarItem.h"
#import "MKStoreManager.h"
#import "MBProgressHUD.h"


@interface  UIViewController(WeatherAddition)<MBProgressHUDDelegate> 

-(void) initTabBarItem:(NSString*)defaultImage selectedImage:(NSString*)activeImage;
-(void) initAdsView;
-(AppDelegate*) getApplicationDelegate;

//-(NSManagedObjectContext*) getManagedObjectContext;

- (Boolean) isAdsDisabled;
- (void)buyAdsDisable:(UIViewController*) viewController;

- (Boolean) isOfflineSupportEnabled;
- (void)buyOfflineSupport:(UIViewController*) viewController;


-(void) showProgressHud;
-(void) stopProgressHud;


-(NSManagedObjectContext*) getManagedObjectContext;

- (IBAction)restorePurashedPressed:(id)sender;

@end
