//
//  DetailViewController.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "City.h"
#import "AppDelegate.h"
#import "MessageUI/MessageUI.h"
#import "IpadSearchCityViewController.h"
#import "MessageUI/MessageUI.h"
#import "StatusViewController.h"
#import "WeatherLocationController.h"

@interface IpadTemperatureViewController : WeatherLocationController<UISearchBarDelegate,MKMapViewDelegate,UIPopoverControllerDelegate, UISplitViewControllerDelegate,RecentSearchesDelegate,MFMailComposeViewControllerDelegate,MFMessageComposeViewControllerDelegate>
{    
    CGSize screenSize;
    
    UIViewController *controller;
        
    
    UISearchBar *searchBar;
    
    IpadSearchCityViewController *recentSearchesController;
    UIPopoverController *recentSearchesPopoverController;

    UIPopoverController *faceBookPopover,*twitterPopover,*mailPopover;
    
    StatusViewController *statusViewController;
    
    MFMailComposeViewController *picker;
    
    UIButton *preferenceBtn,*facbookBarBtn,*mailBarBtn,*twitterBarBtn,*removeAdsBarBtn,*offlneSupportBarBtn,*aboutAppBarBtn;
    
    
    UIToolbar *toolBar;
    
}

@property(nonatomic,retain) IBOutlet  UIToolbar *toolBar;

@property(nonatomic,retain) IBOutlet UISearchBar *searchBar;
@property(nonatomic,retain)    IBOutlet UIButton *preferenceBtn;
@property(nonatomic,retain)   IBOutlet  UIButton *removeAdsBarBtn;
@property(nonatomic,retain)  IBOutlet   UIButton *offlneSupportBarBtn;
@property(nonatomic,retain)  IBOutlet   UIButton *aboutAppBarBtn;

@property (strong, nonatomic) UIPopoverController *masterPopoverController;

@property (strong, nonatomic) UIPopoverController *masterAboutPopoverController;



@property(nonatomic, retain)  IpadSearchCityViewController *recentSearchesController;



@property (nonatomic, retain) UIPopoverController *recentSearchesPopoverController;

@property (nonatomic, retain) UIPopoverController *faceBookPopover;
@property (nonatomic, retain) UIPopoverController *twitterPopover;
@property (nonatomic, retain) UIPopoverController *mailPopover;

@property (nonatomic, retain) StatusViewController *statusViewController;

@property (nonatomic, retain) MFMailComposeViewController *picker;



-(void)initSearchBar;

-(IBAction) showPreferencePopup:(id) sender;

-(IBAction) showAboutAppPopup:(id) sender;

- (IBAction)faceBookTapped:(id)sender;
- (IBAction)twitterTapped:(id)sender;

- (IBAction)showRemoveAds:(id)sender;


- (IBAction)showEmailModalView:(id)sender;

-(void)loadCityTemperature:(City*)city isSourceSearch:(BOOL)isSearch;

- (IBAction)showBuyOfflineSupport:(id)sender;

@end
