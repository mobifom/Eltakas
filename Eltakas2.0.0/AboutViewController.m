//
//  AboutViewController.m
//  Eltakas
//
//  Created by Mohamed Hamdi on 8/8/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import "AboutViewController.h"
#import "PostLinkViewController.h"
#import "Twitter/Twitter.h"
#import "StatusViewController.h"


@implementation AboutViewController


// The designated initializer.  Override if you create the controller programmatically and want to perform customization that is not appropriate for viewDidLoad.
/*
- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization.
    }
    return self;
}
*/


// Implement viewDidLoad to do additional setup after loading the view, typically from a nib.
- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationController.navigationBarHidden=YES;

	// Load a previous session from disk if available.  Note this will call session:didLogin if a valid session exists.
}


									
- (IBAction)faceBookTapped:(id)sender {
  
    
    StatusViewController *statusViewController = [[StatusViewController alloc] init];
    statusViewController.statusText = sharingText;
    
    UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:statusViewController];
    
    [self presentModalViewController:navigationController               animated:NO];
}

- (IBAction)twitterTapped:(id)sender
{
    if(NSClassFromString(@"TWTweetComposeViewController"))
    {
        TWTweetComposeViewController *twitter = [[TWTweetComposeViewController alloc] init];
        
        // Optional: set an image, url and initial text
        [twitter addURL:[NSURL URLWithString:APP_STORE_URL]];
        [twitter setInitialText:sharingText];
        
        // Show the controller
        [self presentModalViewController:twitter animated:YES];
        
        // Called when the tweet dialog has been closed
        twitter.completionHandler = ^(TWTweetComposeViewControllerResult result)
        {
            NSString *title = @"Tweet Status";
            NSString *msg;
            
            if (result == TWTweetComposeViewControllerResultCancelled)
                msg = @"Tweet compostion was canceled.";
            else if (result == TWTweetComposeViewControllerResultDone)
                msg = @"Tweet composition completed.";
            
            // Show alert to see how things went...
            /*
            UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:title message:msg delegate:self cancelButtonTitle:@"Okay" otherButtonTitles:nil];
            [alertView show];
            */
            
            [self displayInfoAlert:title alertBody:msg alertButton:@"Ok"];
            
            // Dismiss the controller
            [self dismissModalViewControllerAnimated:YES];
        };
    }
}

#pragma mark SA_OAuthTwitterController Delegate


#pragma mark SA_OAuthTwitterEngineDelegate

- (void) storeCachedTwitterOAuthData: (NSString *) data forUsername: (NSString *) username {
	
	NSUserDefaults	*defaults = [NSUserDefaults standardUserDefaults];
	
	[defaults setObject: data forKey: @"authData"];
	[defaults synchronize];
}

- (NSString *) cachedTwitterOAuthDataForUsername: (NSString *) username {
	
	return [[NSUserDefaults standardUserDefaults] objectForKey: @"authData"];
}


#pragma mark MGTwitterEngineDelegate Methods

- (void)requestSucceeded:(NSString *)connectionIdentifier {
	
	/*
	UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"تمت بنجاح"		message:@"شكرا٠على نشر البرنامج" 
													   delegate:nil
											  cancelButtonTitle:@"اغلاق"
											  otherButtonTitles:nil];
	[alertView show];
    */
    [self displayInfoAlert:@"تمت بنجاح"	 alertBody:@"شكرا٠على نشر البرنامج"  alertButton:@"اغلاق"];

}

- (IBAction)showEmailModalView:(id)sender
{

	if([MFMailComposeViewController canSendMail])
	{
	
	MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
	picker.mailComposeDelegate = self; // &lt;- very important step if you want feedbacks on what the user did with your email sheet
	
	[picker setSubject:@"برنامج الطقس"];
	
	// Fill out the email body text
//	NSString *pageLink = @"http://bit.ly/nwSEau"; // replace it with yours

    NSString *emailBody = sharingText;
	
	[picker setMessageBody:emailBody isHTML:NO]; // depends. Mostly YES, unless you want to send it as plain text (boring)
	
	picker.navigationBar.barStyle = UIBarStyleBlack; // choose your style, unfortunately, Translucent colors behave quirky.
	
	[self presentModalViewController:picker animated:YES];

	}
	else {
        /*
		
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"خطأ" message:@"خدمة ارسال الايميل غير متاحة على جهازك"
													   delegate:self cancelButtonTitle:@"اغلاق" otherButtonTitles: nil];
        
		[alert show];
        */
        
    [self displayInfoAlert:@"خطأ"	 alertBody:@"خدمة ارسال الايميل غير متاحة على جهازك"  alertButton:@"اغلاق"];

	}

}

- (void)mailComposeController:(MFMailComposeViewController*)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError*)error
{ 	
	switch (result)
	{
		case MFMailComposeResultCancelled:
			break;
		case MFMailComposeResultSaved:
			break;
		case MFMailComposeResultSent:
			break;
		case MFMailComposeResultFailed:
			break;
			
		default:
		{
            /*
			UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Email" message:@"Sending Failed - Unknown Error :-("
														   delegate:self cancelButtonTitle:@"OK" otherButtonTitles: nil];
			[alert show];
             */
            [self displayInfoAlert:@"Email"	 alertBody:@"Sending Failed - Unknown Error :-("  alertButton:@"Ok"];

		}
			
			break;
	}
	
	[self dismissModalViewControllerAnimated:YES];
}

-(IBAction) sendInAppSMS:(id) sender
{
	MFMessageComposeViewController *smsController = [[MFMessageComposeViewController alloc] init];
	if([MFMessageComposeViewController canSendText])
	{
		smsController.body = sharingText;
		//controller.recipients = [NSArray arrayWithObjects:@"12345678", @"87654321", nil];
		smsController.messageComposeDelegate = self;
		[self presentModalViewController:smsController animated:YES];
	}
	
}

- (IBAction)buyOffileSupport:(id)sender
{
    [self buyOfflineSupport:self];
}

- (IBAction)buyAdsDisable:(id)sender
{
    [[MKStoreManager sharedManager] buyFeature:REMOVE_ADS_KEY
                                    onComplete:^(NSString* purchasedFeature,
                                                 NSData* purchasedReceipt,
                                                 NSArray* availableDownloads)
     {
         isAdsDisabled=YES;
         UIView *adwhirlView = [self.view viewWithTag:100];
         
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


- (void)messageComposeViewController:(MFMessageComposeViewController *)controller didFinishWithResult:(MessageComposeResult)result
{
	
	switch (result) {
		case MessageComposeResultCancelled:
        {
			break;
        }
		case MessageComposeResultFailed:
		{
            /*
			UIAlertView *smsAlert = [[UIAlertView alloc] initWithTitle:@"برنامج الطقس" message:@"unknown error"   delegate:self cancelButtonTitle:@"cancel" otherButtonTitles: nil];
			[smsAlert show];
             */
            
            
            [self displayInfoAlert:@"برنامج الطقس"	 alertBody:@"unknown error"  alertButton:@"cancel"];

            
			break;
		}
        default:
        {
            break;
        }
	}
	
	[self dismissModalViewControllerAnimated:YES];
}
									
/*
// Override to allow orientations other than the default portrait orientation.
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
    // Return YES for supported orientations.
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}
*/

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


@end
