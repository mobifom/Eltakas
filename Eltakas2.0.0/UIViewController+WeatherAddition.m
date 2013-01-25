//
//  UIViewController+MapsAddition.m
//  ArabicMaps
//
//  Created by Mohamed Hamdi on 4/14/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "UIViewController+WeatherAddition.h"
#import "GADBannerView.h"


@implementation  UIViewController (WeatherAddition)

-(void)viewWillAppear:(BOOL)animated
{
    UIView *adwhirlView = [self.view viewWithTag:admobTagId];
	
	if([self isAdsDisabled]&&adwhirlView!=nil)
	{
		[adwhirlView removeFromSuperview];
	}
}

-(void) initTabBarItem:(NSString*)defaultImage selectedImage:(NSString*)activeImage
{
    CustomTabBarItem *tabBarItem = [[CustomTabBarItem alloc]init];
    tabBarItem.customStdImage = [UIImage imageNamed:defaultImage];
    
    tabBarItem.customHighlightedImage = [UIImage imageNamed:activeImage];
    
    self.tabBarItem = tabBarItem;
    tabBarItem = nil;
}
-(void) initAdsView
{
    if([self isAdsDisabled]==NO)
	{
        // Create a view of the standard size at the bottom of the screen.
        // Available AdSize constants are explained in GADAdSize.h.
        GADBannerView *bannerView_ ;

  //      if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
    //    {
            bannerView_ = [[GADBannerView alloc] initWithAdSize:kGADAdSizeBanner];
            
            // Specify the ad's "unit identifier." This is your AdMob Publisher ID.
            bannerView_.adUnitID = ADMOB_IPHONE_KEY;
            
            bannerView_.frame  = CGRectMake(0, 1, 320,50);
      //  }
      //  else
       // {
       //     bannerView_ = [[GADBannerView alloc] initWithAdSize:kGADAdSizeLeaderboard];
            
            // Specify the ad's "unit identifier." This is your AdMob Publisher ID.
         //   bannerView_.adUnitID = ADMOB_IPAD_KEY;
        //    bannerView_.frame  = CGRectMake( 0, 890, 728,90);
       // }

        // Let the runtime know which UIViewController to restore after taking
        // the user wherever the ad goes and add it to the view hierarchy.
        bannerView_.rootViewController = self;
        [self.view addSubview:bannerView_];
        
        [bannerView_ setTag:admobTagId];

        // Initiate a generic request to load it with an ad.
        [bannerView_ loadRequest:[GADRequest request]];

    }
    
}

-(AppDelegate*) getApplicationDelegate
{
    return (AppDelegate *)[[UIApplication sharedApplication] delegate]; 
}

- (UIViewController *)viewControllerForPresentingModalView {
	
	return self ;	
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
    [[MKStoreManager sharedManager] buyFeature:REMOVE_ADS_KEY onComplete:^(NSString *  arg1) 
     {
         isAdsDisabled=YES;
         UIView *adwhirlView = [viewController.view viewWithTag:100];
         
         if(adwhirlView!=nil)
         {
             //NSLog(@"removeAds purashed");
             [adwhirlView removeFromSuperview];
         }
     } onCancelled:^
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
    [[MKStoreManager sharedManager] buyFeature:OFFLINE_SUPPORT_KEY onComplete:^(NSString *  arg1)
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
         
         UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:@"تمت العملية بنجاح" message:@"لقد تمت عملية الاستعادة بنجاح" delegate:self cancelButtonTitle:@"تم" otherButtonTitles:nil];
         [alertView show];
         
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
         UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:@"عذرا" message:@"انت لم تقم بشراء ازالة الاعلانات من قبل" delegate:self cancelButtonTitle:@"تم" otherButtonTitles:nil];
         [alertView show];
     }
     
     ];
}

-(NSUInteger)supportedInterfaceOrientations {
    
        return UIInterfaceOrientationMaskPortrait;
}


@end
