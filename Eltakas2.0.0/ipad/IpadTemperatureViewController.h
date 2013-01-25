//
//  DetailViewController.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MapKit/MapKit.h>
#import "City.h"
#import "AppDelegate.h"
#import "MessageUI/MessageUI.h"
#import "IpadSearchCityViewController.h"
#import "SA_OAuthTwitterEngine.h"
#import "SA_OAuthTwitterController.h"
#import "MessageUI/MessageUI.h"
#import "StatusViewController.h"
#import "WeatherLocationController.h"

@interface IpadTemperatureViewController : WeatherLocationController<UISearchBarDelegate,MKMapViewDelegate,UIPopoverControllerDelegate, UISplitViewControllerDelegate,RecentSearchesDelegate,SA_OAuthTwitterEngineDelegate, SA_OAuthTwitterControllerDelegate,MFMailComposeViewControllerDelegate,MFMessageComposeViewControllerDelegate> 
{    
    CGSize screenSize;
    
    UIViewController *controller;
        
    
    UISearchBar *searchBar;
    UIButton *infoBtn;

    IpadSearchCityViewController *recentSearchesController;
    UIPopoverController *recentSearchesPopoverController;

    UIPopoverController *faceBookPopover,*twitterPopover,*mailPopover;
    
    StatusViewController *statusViewController;
    
    MFMailComposeViewController *picker;
    
    UIBarButtonItem *countryListBtn,*facbookBarBtn,*mailBarBtn,*twitterBarBtn,*removeAdsBarBtn,*restoreRemoveAdsBarBtn;
    
    
    UIToolbar *toolBar;

    SA_OAuthTwitterEngine *_engine;
    
}

@property(nonatomic,retain) IBOutlet  UIToolbar *toolBar;

@property(nonatomic,retain) IBOutlet UISearchBar *searchBar;
@property(nonatomic,retain)     UIBarButtonItem *countryListBtn;
@property(nonatomic,retain)     UIBarButtonItem *facbookBarBtn;
@property(nonatomic,retain)     UIBarButtonItem *mailBarBtn;
@property(nonatomic,retain)     UIBarButtonItem *twitterBarBtn;
@property(nonatomic,retain)     UIBarButtonItem *removeAdsBarBtn;
@property(nonatomic,retain)     UIBarButtonItem *restoreRemoveAdsBarBtn;

@property(nonatomic,retain) UIButton *infoBtn;

@property (strong, nonatomic) UIPopoverController *masterPopoverController;


@property (nonatomic, nonatomic)  IpadSearchCityViewController *recentSearchesController;
@property (nonatomic, retain) UIPopoverController *recentSearchesPopoverController;

@property (nonatomic, retain) UIPopoverController *faceBookPopover;
@property (nonatomic, retain) UIPopoverController *twitterPopover;
@property (nonatomic, retain) UIPopoverController *mailPopover;

@property (nonatomic, retain) StatusViewController *statusViewController;

@property (nonatomic, retain) MFMailComposeViewController *picker;

@property(nonatomic,retain)     DBManager *dbManager;


-(UIBarButtonItem *)createSquareBarButtonItemWithImage:(NSString *)imagePath  action:(SEL)actionMethod;

-(void)initSearchBar;

-(IBAction) showCountryPopup:(id) sender;

- (IBAction)faceBookTapped:(id)sender;
- (IBAction)twitterTapped:(id)sender;

- (IBAction)removeAds:(id)sender;


- (IBAction)showEmailModalView:(id)sender;

-(void)loadCityTemperature:(City*)city;

@end
