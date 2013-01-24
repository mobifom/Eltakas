//
//  AboutViewController.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 8/8/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "SA_OAuthTwitterEngine.h"
#import "SA_OAuthTwitterController.h"
#import "MessageUI/MessageUI.h"


@interface AboutViewController : UIViewController <SA_OAuthTwitterEngineDelegate, SA_OAuthTwitterControllerDelegate,MFMailComposeViewControllerDelegate,MFMessageComposeViewControllerDelegate,UINavigationControllerDelegate> {
    
	SA_OAuthTwitterEngine *_engine;
	UIViewController *controller;
	
}



- (IBAction)faceBookTapped:(id)sender;
- (IBAction)twitterTapped:(id)sender;

- (IBAction)showEmailModalView:(id)sender;
-(IBAction) sendInAppSMS:(id) sender;

- (IBAction)buyOffileSupport:(id)sender;
- (IBAction)buyAdsDisable:(id)sender;


@end
