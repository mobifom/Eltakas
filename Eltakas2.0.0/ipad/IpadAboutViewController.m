//
//  AboutViewController.m
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/2/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "IpadAboutViewController.h"
#import <Twitter/Twitter.h>

@implementation IpadAboutViewController

@synthesize backBtn,appDelegate;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        self = [super initWithNibName:@"AboutViewController_Ipad" bundle:nibBundleOrNil];
        
    }
    else
    {
        self = [super initWithNibName:@"AboutViewController" bundle:nibBundleOrNil];
        
    }
    
    if (self) {
        // Custom initialization
    }
    return self;
}

- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate]; 

    if(_engine) return;
	_engine = [[SA_OAuthTwitterEngine alloc] initOAuthWithDelegate:self];
	//_engine.consumerKey = @"gVRzQHM07n7Nlwq93028EA";
	//_engine.consumerSecret = @"sR843MO9iinj8qIYaGSLYDB8THRmMTcc1vgKhKzdPyo";
	
	_engine.consumerKey = TWITTER_CONSUMER_KEY;
	_engine.consumerSecret = TWITTER_CONSUMER_SECRET;

    sharingText = @"ان استخدم برنامج دليلك للمواقع العربية حملة الان مجانا علي متجر آبل. http://bit.ly/ArabicSitesDirectory";
    
    // Do any additional setup after loading the view from its nib.
}

- (IBAction)backActionPressed:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}

//sharing methods
- (IBAction)faceBookTapped:(id)sender
{
    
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
        [twitter addURL:[NSURL URLWithString:[NSString stringWithString:APP_STORE_URL]]];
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
            UIAlertView* alertView = [[UIAlertView alloc] initWithTitle:title message:msg delegate:self cancelButtonTitle:@"Okay" otherButtonTitles:nil];
            [alertView show];
            
            // Dismiss the controller
            [self dismissModalViewControllerAnimated:YES];
        };
    }
    else
    {
        if([_engine isAuthorized])
        {
            [_engine sendUpdate:sharingText ];
		
        }else {
            if(controller==nil)
                controller = [SA_OAuthTwitterController controllerToEnterCredentialsWithTwitterEngine: _engine delegate: self];
            [self presentModalViewController: controller animated: YES];
        }
    }
    
}

- (IBAction)showEmailModalView:(id)sender
{
    if([MFMailComposeViewController canSendMail])
	{
        
        MFMailComposeViewController *picker = [[MFMailComposeViewController alloc] init];
        picker.mailComposeDelegate = self; // &lt;- very important step if you want feedbacks on what the user did with your email sheet
        
        [picker setSubject:@"العلاج بالقرآن"];
        
        // Fill out the email body text
        //	NSString *pageLink = @"http://bit.ly/nwSEau"; // replace it with yours
        //NSString *iTunesLink = @"http://bit.ly/oG9syQ"; // replate it with yours
        NSString *emailBody = sharingText;
        
        [picker setMessageBody:emailBody isHTML:NO]; // depends. Mostly YES, unless you want to send it as plain text (boring)
        
        picker.navigationBar.barStyle = UIBarStyleBlack; // choose your style, unfortunately, Translucent colors behave quirky.
        
        [self presentModalViewController:picker animated:YES];
	}
	else {
		
		UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"خطأ" message:@"خدمة ارسال البريد الالكترونى غير متوفرة على جهازك"
													   delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles: nil];
		[alert show];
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
            UIAlertView *alert = [[UIAlertView alloc] initWithTitle:@"Email" message:@"Sending Failed - Unknown Error :-("
                                                           delegate:self cancelButtonTitle:@"OK" otherButtonTitles: nil];
            [alert show];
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
- (void)messageComposeViewController:(MFMessageComposeViewController *)controller didFinishWithResult:(MessageComposeResult)result
{
	switch (result) {
		case MessageComposeResultCancelled:
        { 
			break;
        }
		case MessageComposeResultFailed:
		{
            
			UIAlertView *smsAlert = [[UIAlertView alloc] initWithTitle:@"رسائل عيد الاضحى" message:@"unknown error"   delegate:self cancelButtonTitle:@"cancel" otherButtonTitles: nil];
			[smsAlert show];			
			break;
		}
        default:
        {
            break;   
        }
	}
	
	[self dismissModalViewControllerAnimated:YES];
}

#pragma mark SA_OAuthTwitterController Delegate

- (void) OAuthTwitterController: (SA_OAuthTwitterController *) controller authenticatedWithUsername: (NSString *) username {
    [_engine sendUpdate:sharingText];
    
}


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
    
    
    UIAlertView *alertView = [[UIAlertView alloc] initWithTitle:@"تمت بنجاح"	message:@"تم ارسال الرسالة" 
                                                       delegate:nil
                                              cancelButtonTitle:@"الغاء"
                                              otherButtonTitles:nil];
    [alertView show];
}


-(IBAction) removeAdsAction:(id) sender
{
    //if([appDelegate isAdsDisabled]==NO)
    //{
     //   [appDelegate buyAdsDisable:self];
    //}
}



- (UIViewController *)viewControllerForPresentingModalView {
	
	return self ;	
}


- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
