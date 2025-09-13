//
//  AboutViewController.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 8/8/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "MessageUI/MessageUI.h"


@interface AboutViewController : UIViewController <MFMailComposeViewControllerDelegate,MFMessageComposeViewControllerDelegate,UINavigationControllerDelegate> {
    
	UIViewController *controller;
	
}



- (IBAction)faceBookTapped:(id)sender;
- (IBAction)twitterTapped:(id)sender;

- (IBAction)showEmailModalView:(id)sender;
-(IBAction) sendInAppSMS:(id) sender;

- (IBAction)buyOffileSupport:(id)sender;
- (IBAction)buyAdsDisable:(id)sender;


@end
