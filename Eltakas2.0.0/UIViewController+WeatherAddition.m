//
//  UIViewController+MapsAddition.m
//  ArabicMaps
//
//  Created by Mohamed Hamdi on 4/14/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "UIViewController+WeatherAddition.h"
#import <objc/runtime.h>


@implementation  UIViewController (WeatherAddition)

static char defaultHashKey ;

- (void)setInterstitial:(GADInterstitial* )aObject
{
    objc_setAssociatedObject(self, &defaultHashKey, aObject, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (GADInterstitial* )interstitial
{
    return objc_getAssociatedObject(self, &defaultHashKey);
}

-(void)viewWillAppear:(BOOL)animated
{
    UIView *adsView = [self.view viewWithTag:adsTagId];

	if([self isAdsDisabled]&&adsView!=nil)
	{
            [adsView removeFromSuperview];
	}
}

-(void) initTabBarItem:(NSString*)defaultImage selectedImage:(NSString*)activeImage
{
    CustomTabBarItem *tabBarItem = [[CustomTabBarItem alloc]init];
    tabBarItem.customStdImage = [UIImage imageNamed:defaultImage];
    
    tabBarItem.customHighlightedImage = [UIImage imageNamed:activeImage];
    
    self.tabBarItem = tabBarItem;
  //  tabBarItem = nil;
}
-(void) initAdsView
{
    if([self isAdsDisabled]==NO)
	{
        // Create a view of the standard size at the bottom of the screen.
        // Available AdSize constants are explained in GADAdSize.h.
        GADBannerView  *bannerView;
        
        if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
        {
            bannerView = [[GADBannerView alloc] initWithAdSize:kGADAdSizeSmartBannerPortrait origin:CGPointMake(0, 1)];
            bannerView.adUnitID = MOPUB_IPHONE_KEY;
        }
        else
        {
            bannerView = [[GADBannerView alloc] initWithAdSize:kGADAdSizeSmartBannerPortrait origin:CGPointMake(15, 52)];
            bannerView.adUnitID = MOPUB_IPAD_KEY;
        }
        bannerView.rootViewController = self;
        
        GADRequest *request = [GADRequest request];
        
        //request.testDevices = [NSArray arrayWithObjects:@"Simulator",@"1103cb7f958a7886acc7b464ddf6d85c", nil];

      //  NSLog(@"Google Mobile Ads SDK version: %@", [GADRequest sdkVersion]);

        
        [self.view addSubview:bannerView];
        
        [bannerView loadRequest:request];
        
    }
//    self.interstitial = nil;
    
}

- (void)initializeInterstitial
{
    
    if([self isAdsDisabled]==NO)
	{
        NSString *adsKey;
        if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
            
            adsKey = MOPUB_IPHONE_INTERSTITIAL_KEY;
        }else
        {
            adsKey = MOPUB_IPAD_INTERSTITIAL_KEY;
        }

        self.interstitial = [[GADInterstitial alloc] initWithAdUnitID:adsKey];
        
        GADRequest *request = [GADRequest request];
        self.interstitial.delegate = self;
        // Requests test ads on test devices.
        //request.testDevices = [NSArray arrayWithObjects:@"Simulator",@"1103cb7f958a7886acc7b464ddf6d85c", nil];

        [self.interstitial loadRequest:request];
    }
    
}

-(AppDelegate*) getApplicationDelegate
{
    return (AppDelegate *)[[UIApplication sharedApplication] delegate]; 
}

- (UIViewController *)rootViewControllerForAd {
	
	return self ;	
}

- (Boolean) isAdsDisabled
{
	return [MKStoreManager isFeaturePurchased:REMOVE_ADS_KEY];
}

- (void)buyAdsDisable:(UIViewController*) viewController
{
    [[MKStoreManager sharedManager] buyFeature:REMOVE_ADS_KEY
                                    onComplete:^(NSString* purchasedFeature,
                                                 NSData* purchasedReceipt,
                                                 NSArray* availableDownloads)
     {
         isAdsDisabled=YES;
         UIView *adView = [viewController.view viewWithTag:adsTagId];
         
         if(adView!=nil)
         {
             //NSLog(@"removeAds purashed");
             [adView removeFromSuperview];
             adView = nil;
         }
     }
    onCancelled:^
     {
     }
     ];
}
- (Boolean) isOfflineSupportEnabled
{
    return [MKStoreManager isFeaturePurchased:OFFLINE_SUPPORT_KEY];
}
- (void)buyOfflineSupport:(UIViewController*) viewController
{
    [[MKStoreManager sharedManager] buyFeature:OFFLINE_SUPPORT_KEY
                                    onComplete:^(NSString* purchasedFeature,
                                                 NSData* purchasedReceipt,
                                                 NSArray* availableDownloads)
     {
         isOfflineSupport=YES;
         //do some processing to handle buying offline support 
     } onCancelled:^
     {
     }
     ];
   
}


-(void) showProgressHud
{
    MBProgressHUD *progressHud = [[MBProgressHUD alloc]initWithView:self.view];
    progressHud.tag = progressHudTagId;
    progressHud.labelText=@"جارى التحميل..";
    
    progressHud.delegate = self;
    
    [self.view addSubview:progressHud];
    
   // [progressHud showWhileExecuting:@selector(isDataLoadingCompleted) onTarget:self withObject:nil animated:YES];
    
//   progressHud.bounds = CGRectMake(50, 0, 320, 460);


   [progressHud show:YES];
}

-(void) stopProgressHud
{
    
	MBProgressHUD *progressHud = (MBProgressHUD*)[self.view viewWithTag:progressHudTagId];
    
    if(progressHud!=nil)
	{
		//NSLog(@"removeAds purashed");
		[progressHud removeFromSuperview];
	}
}


-(NSManagedObjectContext*) getManagedObjectContext
{
    return [self getApplicationDelegate].managedObjectContext;
}
/*
- (CLLocation *)locationInfo
{
    return  [self getApplicationDelegate].lastKnownLocation;
}
*/


- (IBAction)restorePurashedPressed:(id)sender
{
    
    [[MKStoreManager sharedManager] restorePreviousTransactionsOnComplete:^(void)
     {
         /*
         UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:@"تمت العملية بنجاح" message:@"لقد تمت عملية الاستعادة بنجاح" delegate:self cancelButtonTitle:@"تم" otherButtonTitles:nil];
         [alertView show];
         */
         [self displayInfoAlert:@"تمت العملية بنجاح" alertBody:@"لقد تمت عملية الاستعادة بنجاح" alertButton:@"تم"];
         
         if([self isOfflineSupportEnabled])
         {
             isAdsDisabled = YES;
             
             UIView *adwhirlView = [self.view viewWithTag:100];
         
             if(adwhirlView!=nil)
             {
             //NSLog(@"removeAds purashed");
                 [adwhirlView removeFromSuperview];
             }
         }
        if([self isOfflineSupportEnabled])
        {
            isOfflineSupport = YES;
        }
     }
    onError:^(NSError *error)
     {
         /*
         UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:@"عذرا" message:@"انت لم تقم بشراء ازالة الاعلانات من قبل" delegate:self cancelButtonTitle:@"تم" otherButtonTitles:nil];
         [alertView show];
         */
         
         [self displayInfoAlert:@"عذرا" alertBody:@"انت لم تقم بشراء ازالة الاعلانات من قبل" alertButton:@"تم"];
         
     }
     
     ];
}


-(void)saveDeviceOnServer:(NSString*)deviceToken
{
    NSString *deviceName = [[UIDevice currentDevice] name];
    NSString *osVersion = [[UIDevice currentDevice] systemVersion] ;
    NSString *modelType = [[UIDevice currentDevice] model] ;
    
   
    
    NSString *url = [NSString stringWithFormat:@"%@pn/v1/registerDevice?token=%@&appKey=%@&modelType=%@&deviceName=%@&osVersion=%@", PUSH_NOTIFICATION_CENTER_SERVER,
                     [deviceToken urlEncodeUsingEncoding:NSUTF8StringEncoding], APPLICATION_NAME ,[modelType urlEncodeUsingEncoding:NSUTF8StringEncoding], [deviceName urlEncodeUsingEncoding:NSUTF8StringEncoding] , [osVersion urlEncodeUsingEncoding:NSUTF8StringEncoding]  ];    
    
    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:url]];
    [NSURLConnection  connectionWithRequest:request delegate:self];
    
    
}

-(NSUInteger)supportedInterfaceOrientations {
    
        return UIInterfaceOrientationMaskPortrait;
}



-(void)displayInfoAlert:(NSString*)header alertBody:(NSString*)body alertButton:(NSString*)button
{
    if ([[iosVersion objectAtIndex:0] intValue] >= 8)
    {
        // Alert style
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:header    message:body preferredStyle:UIAlertControllerStyleAlert];
        
        
        UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:button style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        }];
        
        // Add actions to the controller so they will appear
        [alert addAction:doNothingAction];
        
        // Finally present the action
        [self presentViewController:alert animated:YES completion:nil];
    }
    else
    {
        
        UIAlertView *myAlert = [[UIAlertView alloc]
                                initWithTitle:header  message:body
                                delegate:self
                                cancelButtonTitle:button
                                otherButtonTitles:nil];
        [myAlert show];
    }

}


#pragma mark Ad Request Lifecycle Notifications

/// Called when an interstitial ad request succeeded. Show it at the next transition point in your
/// application such as when transitioning between view controllers.
- (void)interstitialDidReceiveAd:(GADInterstitial *)ad
{
    if ([self.interstitial isReady]) {
        [self.interstitial presentFromRootViewController:self];
    }
}

/// Called when an interstitial ad request completed without an interstitial to
/// show. This is common since interstitials are shown sparingly to users.
- (void)interstitial:(GADInterstitial *)ad didFailToReceiveAdWithError:(GADRequestError *)error
{

}


#pragma mark Display-Time Lifecycle Notifications

/// Called just before presenting an interstitial. After this method finishes the interstitial will
/// animate onto the screen. Use this opportunity to stop animations and save the state of your
/// application in case the user leaves while the interstitial is on screen (e.g. to visit the App
/// Store from a link on the interstitial).
- (void)interstitialWillPresentScreen:(GADInterstitial *)ad
{
}


/// Called before the interstitial is to be animated off the screen.
- (void)interstitialWillDismissScreen:(GADInterstitial *)ad
{
}


/// Called just after dismissing an interstitial and it has animated off the screen.
- (void)interstitialDidDismissScreen:(GADInterstitial *)ad{

}


/// Called just before the application will background or terminate because the user clicked on an
/// ad that will launch another application (such as the App Store). The normal
/// UIApplicationDelegate methods, like applicationDidEnterBackground:, will be called immediately
/// before this.
- (void)interstitialWillLeaveApplication:(GADInterstitial *)ad
{
}

@end