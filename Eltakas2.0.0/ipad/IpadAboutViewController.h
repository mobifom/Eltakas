//
//  AboutViewController.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/2/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
#import "SA_OAuthTwitterEngine.h"
#import "SA_OAuthTwitterController.h"
#import "MessageUI/MessageUI.h"
#import "StatusViewController.h"



@interface IpadAboutViewController : UIViewController<SA_OAuthTwitterEngineDelegate, SA_OAuthTwitterControllerDelegate,MFMailComposeViewControllerDelegate,MFMessageComposeViewControllerDelegate,UINavigationControllerDelegate>

{
    UIButton *backBtn;
    AppDelegate *appDelegate;
    
    SA_OAuthTwitterEngine *_engine;
    UIViewController *controller;
    
    NSString *sharingText;
}

@property (nonatomic, retain) AppDelegate *appDelegate;


//sharing methods
- (IBAction)faceBookTapped:(id)sender;
- (IBAction)twitterTapped:(id)sender;

- (IBAction)showEmailModalView:(id)sender;
-(IBAction) sendInAppSMS:(id) sender;

-(IBAction) removeAdsAction:(id) sender;




@property(nonatomic,retain) IBOutlet     UIButton *backBtn;


@end
