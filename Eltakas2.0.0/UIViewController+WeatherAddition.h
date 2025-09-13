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
@import GoogleMobileAds;
//#import "MPAdView.h"
//#import "MPInterstitialAdController.h"


@interface  UIViewController(WeatherAddition)<MBProgressHUDDelegate,GADInterstitialDelegate>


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

-(void)saveDeviceOnServer:(NSString*)deviceToken;

- (void)initializeInterstitial;

-(void)displayInfoAlert:(NSString*)header alertBody:(NSString*)body alertButton:(NSString*)button;

@property (nonatomic,retain)  GADInterstitial* interstitial;

@end
