//
//  PostLinkViewController.m
//  Facebook Demo
//
//  Created by Andy Yanok on 3/6/11.
//  Copyright 2011 __MyCompanyName__. All rights reserved.
//

#import "PostLinkViewController.h"


@implementation PostLinkViewController
@synthesize txtLink, txtCaption;

- (IBAction) btnPostPress:(id) sender {
	
	[self.txtLink resignFirstResponder];
	[self.txtCaption resignFirstResponder];
	
	//we will release this object when it is finished posting
	FBFeedPost *post = [[FBFeedPost alloc] initWithLinkPath:self.txtLink.text caption:self.txtCaption.text];
	[post publishPostWithDelegate:self];
	
	IFNNotificationDisplay *display = [[IFNNotificationDisplay alloc] init];
	display.type = NotificationDisplayTypeLoading;
	display.tag = NOTIFICATION_DISPLAY_TAG;
	[display setNotificationText:@"Posting Link..."];
	[display displayInView:self.view atCenter:CGPointMake(self.view.center.x, self.view.center.y-100.0) withInterval:0.0];
	[display release];
}

#pragma mark -
#pragma mark FBFeedPostDelegate

- (void) failedToPublishPost:(FBFeedPost*) _post {

	UIView *dv = [self.view viewWithTag:NOTIFICATION_DISPLAY_TAG];
	[dv removeFromSuperview];
	
	IFNNotificationDisplay *display = [[IFNNotificationDisplay alloc] init];
	display.type = NotificationDisplayTypeText;
	[display setNotificationText:@"Failed To Post"];
	[display displayInView:self.view atCenter:CGPointMake(self.view.center.x, self.view.center.y-100.0) withInterval:1.5];
	[display release];
	
	//release the alloc'd post
	[_post release];
}

- (void) finishedPublishingPost:(FBFeedPost*) _post {

	UIView *dv = [self.view viewWithTag:NOTIFICATION_DISPLAY_TAG];
	[dv removeFromSuperview];
	
	IFNNotificationDisplay *display = [[IFNNotificationDisplay alloc] init];
	display.type = NotificationDisplayTypeText;
	[display setNotificationText:@"Finished Posting"];
	[display displayInView:self.view atCenter:CGPointMake(self.view.center.x, self.view.center.y-100.0) withInterval:1.5];
	[display release];
	
	//release the alloc'd post
	[_post release];
}

#pragma mark -
#pragma mark LoadView

- (void)viewDidLoad {
    [super viewDidLoad];
    
    UIImage *buttonImage = [UIImage imageNamed:@"back-button.png"];
    UIButton *aButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [aButton setImage:buttonImage forState:UIControlStateNormal];
    aButton.frame = CGRectMake(0.0, 0.0, 36., 30.);
    
    // Initialize the UIBarButtonItem
    UIBarButtonItem *backAppButton = [[UIBarButtonItem alloc] initWithCustomView:aButton];
    
    // Set the Target and Action for aButton
    [aButton addTarget:self action:@selector(backAction:) forControlEvents:UIControlEventTouchUpInside];
    
	
	//UIBarButtonItem *aboutAppButton = [[UIBarButtonItem alloc] initWithTitle:NSLocalizedString(@"AboutApp",@"About App") style:UIBarButtonItemStyleBordered target:self action:@selector(aboutApplication:)];
	[self.navigationItem setLeftBarButtonItem:backAppButton];
	
	[backAppButton release];
	backAppButton=nil;
	
	self.txtCaption.text=NSLocalizedString(@"twitterMsg",@"I am using Arabic spring cartoons, available on app store http://bit.ly/oG9syQ"); 
    
	self.title = @"Post A Link";
	
	UIBarButtonItem *btnPost = [[UIBarButtonItem alloc] initWithTitle:@"Post" style:UIBarButtonItemStyleBordered 
															   target:self action:@selector(btnPostPress:)];
	self.navigationItem.rightBarButtonItem = btnPost;
	[btnPost release];
}

-(void) backAction:(id)sender
{
    
    [UIView beginAnimations:@"animation" context:nil];
    [UIView setAnimationDuration: 0.7];
    [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
    [UIView setAnimationTransition:UIViewAnimationTransitionFlipFromRight forView:self.navigationController.view cache:NO ]; 
    
	
    [self.navigationController popViewControllerAnimated:YES];
    
    [UIView commitAnimations];
    
    
}

- (void)didReceiveMemoryWarning {
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc. that aren't in use.
}

- (void)viewDidUnload {
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}


- (void)dealloc {
	[txtLink release];
	[txtCaption release];
    [super dealloc];
}


@end
