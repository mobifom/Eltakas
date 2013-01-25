//
//  DetailViewController.m
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "IpadTemperatureViewController.h"
#import "AboutViewController.h"
#import <QuartzCore/QuartzCore.h>
#import "StatusViewController.h"

#import "Twitter/Twitter.h"



@implementation IpadTemperatureViewController

@synthesize  infoBtn,searchBar,recentSearchesController,recentSearchesPopoverController,countryListBtn,facbookBarBtn,mailBarBtn,twitterBarBtn,restoreRemoveAdsBarBtn,removeAdsBarBtn,toolBar,faceBookPopover,twitterPopover,mailPopover,statusViewController,picker;

@synthesize masterPopoverController = _masterPopoverController;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{

        self = [super initWithNibName:@"IpadTemperatureViewController" bundle:nibBundleOrNil];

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
    
    // Create and configure a search bar.
    self.navigationController.navigationBarHidden=YES;   
    
  //  self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rightItemView];
	
    
    facbookBarBtn = [self createSquareBarButtonItemWithImage:@"facebook_ipad.png" action:@selector(faceBookTapped:)];
    
    mailBarBtn = [self createSquareBarButtonItemWithImage:@"mail_ipad.png" action:@selector(showEmailModalView:)];
    
    twitterBarBtn = [self createSquareBarButtonItemWithImage:@"twitter_ipad.png" action:@selector(twitterTapped:)];
    
    removeAdsBarBtn = [self createSquareBarButtonItemWithImage:@"Market.png" action:@selector(removeAds:)];
    
    restoreRemoveAdsBarBtn = [self createSquareBarButtonItemWithImage:@"restore_ipad.png" action:@selector(restorePurashedPressed:)];
    
    countryListBtn = [self createSquareBarButtonItemWithImage:@"cities-ipad.png" action:@selector(showCountryPopup:)];
    
    
    NSMutableArray     *items = [toolBar.items mutableCopy];
    [items insertObject:facbookBarBtn atIndex:1];
    [items insertObject:mailBarBtn  atIndex:1];
    [items insertObject:twitterBarBtn  atIndex:1];
    [items insertObject:removeAdsBarBtn  atIndex:1];
    [items insertObject:restoreRemoveAdsBarBtn  atIndex:1];
    
    
   
    
    if(_engine) return;
	_engine = [[SA_OAuthTwitterEngine alloc] initOAuthWithDelegate:self];
	//_engine.consumerKey = @"gVRzQHM07n7Nlwq93028EA";
	//_engine.consumerSecret = @"sR843MO9iinj8qIYaGSLYDB8THRmMTcc1vgKhKzdPyo";
	
	_engine.consumerKey = TWITTER_CONSUMER_KEY;
	_engine.consumerSecret = TWITTER_CONSUMER_SECRET;

    [self setContentSizeForViewInPopover:CGSizeMake(320, 500)];

    
    //[self initSearchBar];
    
    recentSearchesController = [[IpadSearchCityViewController alloc] init];
    recentSearchesController.delegate = self;

    //For adding maps button
        
        [items insertObject:countryListBtn atIndex:0];

    toolBar.items = items;
    
    [self startLocationManager];
    
    [self initAdsView];
    
}
-(void)initSearchBar
{
    UIDeviceOrientation orientation = [[UIDevice currentDevice] orientation];

    if ( orientation == UIDeviceOrientationPortrait||orientation == UIDeviceOrientationPortraitUpsideDown)
    {
        searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(430, 20.0, 250.0, 0.0)];
        infoBtn = [[UIButton alloc]initWithFrame:CGRectMake(700, 10.0, 60.0, 40.0)];
    }
    else
    {
        searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(370, 20.0, 220.0, 0.0)];
        infoBtn = [[UIButton alloc]initWithFrame:CGRectMake(620, 20.0, 60.0, 20.0)];
    }

    searchBar.delegate = self;
    [infoBtn setImage:[UIImage imageNamed:@"about-prog.png"] forState:UIControlStateNormal];
    
    
    [self.navigationController.navigationBar addSubview:searchBar]; 
    [self.navigationController.navigationBar addSubview:infoBtn]; 
    [self.navigationController.navigationBar addSubview:searchBar]; 

}

-(UIBarButtonItem *)createSquareBarButtonItemWithImage:(NSString *)imagePath  action:(SEL)actionMethod
{
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    // Since the buttons can be any width we use a thin image with a stretchable center point
    UIImage *buttonImage = [[UIImage imageNamed:imagePath] stretchableImageWithLeftCapWidth:5 topCapHeight:0];
//    UIImage *buttonPressedImage = [[UIImage imageNamed:@"SquareButton_pressed.png"] stretchableImageWithLeftCapWidth:5 topCapHeight:0];
    
    [[button titleLabel] setFont:[UIFont boldSystemFontOfSize:12.0]];
    [button setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    [button setTitleColor:[UIColor whiteColor] forState:UIControlStateHighlighted];
    [button setTitleShadowColor:[UIColor colorWithWhite:1.0 alpha:0.7] forState:UIControlStateNormal];
    [button setTitleShadowColor:[UIColor clearColor] forState:UIControlStateHighlighted];
    [[button titleLabel] setShadowOffset:CGSizeMake(0.0, 1.0)];
    
    CGRect buttonFrame = [button frame];
    buttonFrame.size.width = 30;
    buttonFrame.size.height = 30;
    [button setFrame:buttonFrame];
    
    [button setBackgroundImage:buttonImage forState:UIControlStateNormal];
   // [button setBackgroundImage:buttonPressedImage forState:UIControlStateHighlighted];
    
//    [button setTitle:t forState:UIControlStateNormal];
    
    
    [button addTarget:self action:actionMethod forControlEvents:UIControlEventTouchUpInside];
    
    UIBarButtonItem *buttonItem = [[UIBarButtonItem alloc] initWithCustomView:button];
    
    
    return buttonItem;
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


#pragma mark - Split view

- (void)splitViewController:(UISplitViewController *)splitController willHideViewController:(UIViewController *)viewController withBarButtonItem:(UIBarButtonItem *)barButtonItem forPopoverController:(UIPopoverController *)popoverController
{
//    barButtonItem.title = NSLocalizedString(@"Master", @"Master");
//    [self.navigationItem setLeftBarButtonItem:barButtonItem animated:YES];
    
    NSMutableArray     *items = [toolBar.items mutableCopy];
    [items insertObject:countryListBtn atIndex:0];
    toolBar.items = items;

    self.masterPopoverController = popoverController;
}

- (void)splitViewController:(UISplitViewController *)splitController willShowViewController:(UIViewController *)viewController invalidatingBarButtonItem:(UIBarButtonItem *)barButtonItem
{
    // Called when the view is shown again in the split view, invalidating the button and popover controller.
//    [self.navigationItem setLeftBarButtonItem:nil animated:YES];
    self.navigationController.navigationBarHidden=YES;   
    
    NSMutableArray     *items = [toolBar.items mutableCopy];
    [items removeObject: countryListBtn];
    toolBar.items = items;

    
    self.masterPopoverController = nil;
}


- (void)orientationChanged:(NSNotification *)notification {
    UIDeviceOrientation orientation = [[UIDevice currentDevice] orientation];
    
  //  NSLog(@"orientation change in details");
    
    UIView *adWhirlView = [self.view viewWithTag:admobTagId];
   
    if (orientation == UIDeviceOrientationLandscapeLeft||orientation == UIDeviceOrientationLandscapeRight)
        {
      //      searchBar.frame =CGRectMake(370, 20.0, 220.0, 0.0);
       //     infoBtn.frame = CGRectMake(620, 20.0, 60.0, 40.0);           

            if(adWhirlView!=nil)
                adWhirlView.frame = CGRectMake(-5, 650, 728,90); 
            
        }
        else  if (orientation == UIDeviceOrientationPortrait||orientation == UIDeviceOrientationPortraitUpsideDown)
        {
         //   searchBar.frame = CGRectMake(430, 20.0, 250.0, 0.0);
         //   infoBtn.frame = CGRectMake(700, 10.0, 60.0, 40.0);
            
            if(adWhirlView!=nil)
                adWhirlView.frame = CGRectMake( 10, 910, 728,90);
        }
    
}


- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return YES;
}

//For search bar 

- (void)finishSearchWithString:(NSString *)searchString {
    
    // Conduct the search. In this case, simply report the search term used.
    [recentSearchesPopoverController dismissPopoverAnimated:YES];
    self.recentSearchesPopoverController = nil;

    [searchBar resignFirstResponder];
}


#pragma mark -
#pragma mark Search results controller delegate method

- (void)recentSearchesController:(IpadSearchCityViewController *)controller didSelectString:(NSString *)searchString {
    
    // The user selected a row in the recent searches list (UITableView).
    // Set the text in the search bar to the search string, and conduct the search.
    //
    searchBar.text = searchString;
    [self finishSearchWithString:searchString];
}


#pragma mark -
#pragma mark Search bar delegate methods

- (void)searchBarTextDidBeginEditing:(UISearchBar *)aSearchBar {
    
    if (recentSearchesPopoverController == nil) // create the popover if not already open
    {
        // Create a navigation controller to contain the recent searches controller,
        // and create the popover controller to contain the navigation controller.
        UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:self.recentSearchesController];
        
        UIPopoverController *popover = [[UIPopoverController alloc] initWithContentViewController:navigationController];
        self.recentSearchesPopoverController = popover;
        recentSearchesPopoverController.delegate = self;
        
        // Ensure the popover is not dismissed if the user taps in the search bar.
        popover.passthroughViews = [NSArray arrayWithObject:searchBar];
        
        // Display the search results controller popover.
        [recentSearchesPopoverController presentPopoverFromRect:[searchBar bounds]
                                                         inView:searchBar
                                       permittedArrowDirections:UIPopoverArrowDirectionAny animated:YES];
    }
}


- (void)searchBarTextDidEndEditing:(UISearchBar *)aSearchBar {
    
    // If the user finishes editing text in the search bar by, for example:
    // tapping away rather than selecting from the recents list, then just dismiss the popover
    //
    
    // dismiss the popover, but only if it's confirm UIActionSheet is not open
    //  (UIActionSheets can take away first responder from the search bar when first opened)
    //
    // the popover's main view controller is a UINavigationController; so we need to inspect it's top view controller
    //
    if (recentSearchesPopoverController != nil)
    {
        UINavigationController *navController = (UINavigationController *)recentSearchesPopoverController.contentViewController;
        IpadSearchCityViewController *searchesController = (IpadSearchCityViewController *)navController.topViewController;

        [recentSearchesPopoverController dismissPopoverAnimated:YES];
            self.recentSearchesPopoverController = nil;
    }    
    [aSearchBar resignFirstResponder];
}


- (void)searchBar:(UISearchBar *)searchBar textDidChange:(NSString *)searchText {
    
    // When the search string changes, filter the recents list accordingly.
    [recentSearchesController filterResultsUsingString:searchText];
}


- (void)searchBarSearchButtonClicked:(UISearchBar *)aSearchBar {
    
    // When the search button is tapped, add the search term to recents and conduct the search.
    NSString *searchString = [searchBar text];
    
    [recentSearchesController filterResultsUsingString:searchString];
    [self finishSearchWithString:searchString];
}


- (void)popoverControllerDidDismissPopover:(UIPopoverController *)popoverController {
    
    // Remove focus from the search bar without committing the search.
    [searchBar resignFirstResponder];
}


-(IBAction) showCountryPopup:(id) sender
{
    [self.masterPopoverController presentPopoverFromRect:countryListBtn.customView.frame
                                                     inView:countryListBtn.customView
                                   permittedArrowDirections:UIPopoverArrowDirectionUp animated:YES];
}

- (IBAction)removeAds:(id)sender
{
    if([self isAdsDisabled]==NO)
    {
        [self buyAdsDisable:self];
    }
}


//sharing methods
- (IBAction)faceBookTapped:(id)sender
{
    if(faceBookPopover==nil)
    {
        statusViewController = [[StatusViewController alloc] init];

        UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:statusViewController];

        faceBookPopover = [[UIPopoverController alloc] initWithContentViewController:navigationController];
    
    
        faceBookPopover.delegate = self;
    
        statusViewController.statusText = sharingText;

        faceBookPopover.popoverContentSize=CGSizeMake(300,500);

    }
    
    // Display the search results controller popover.
    [faceBookPopover presentPopoverFromRect:CGRectMake(500,10, 30, 30)
                             inView:self.toolBar
           permittedArrowDirections:UIPopoverArrowDirectionUp animated:YES];
    
    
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
            UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:twitter];
            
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
            
            
            if(twitterPopover ==nil)
            {
                UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:controller];

                
                twitterPopover  = [[UIPopoverController alloc] initWithContentViewController:navigationController];
                twitterPopover.delegate = self;
                twitterPopover.popoverContentSize=CGSizeMake(300,500);
            }
            

            // Display the search results controller popover.
            [twitterPopover presentPopoverFromRect:CGRectMake(400,10, 30, 30)
                                            inView:self.toolBar
                          permittedArrowDirections:UIPopoverArrowDirectionUp animated:YES];
            
        }
    }
    
}

- (IBAction)showEmailModalView:(id)sender
{
    if([MFMailComposeViewController canSendMail])
	{
        if(mailPopover==nil)
        {  
            
            picker = [[MFMailComposeViewController alloc] init];
            picker.mailComposeDelegate = self; // &lt;- very important step if you want feedbacks on what the user did with your email sheet
        
            [picker setSubject:@"خرائط المدن العربية"];
        
        // Fill out the email body text
        //	NSString *pageLink = @"http://bit.ly/nwSEau"; // replace it with yours
        //NSString *iTunesLink = @"http://bit.ly/oG9syQ"; // replate it with yours
            NSString *emailBody = sharingText;
        
            [picker setMessageBody:emailBody isHTML:NO]; // depends. Mostly YES, unless you want to send it as plain text (boring)
        
            picker.navigationBar.barStyle = UIBarStyleBlack; // choose your style, unfortunately, Translucent colors behave quirky.
        
 //           UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:picker];
        
            mailPopover= [[UIPopoverController alloc] initWithContentViewController:picker];
        
            mailPopover.delegate = self;
            
            mailPopover.popoverContentSize=CGSizeMake(300,500);
        }
        // Display the search results controller popover.

        
        [mailPopover presentPopoverFromRect:CGRectMake(450,10, 30, 30)
                                 inView:self.toolBar
               permittedArrowDirections:UIPopoverArrowDirectionUp animated:YES];	}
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
-(void)loadCityTemperature:(City*)city;
{
    if(!isOnline&&([self isOfflineSupportEnabled]==NO||city.temperature==nil))
    {
        UIAlertView *myAlert = [[UIAlertView alloc]
								initWithTitle:@"لا يوجد اتصال بالانترنت"  message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث"
								delegate:self
								cancelButtonTitle:@"متابعة"
								otherButtonTitles:nil];
		[myAlert show];
    }
    else{
        
        
        [self loadCityWeatherData:city];
        
    }
}



#pragma mark -
#pragma mark View lifecycle

// Override to allow orientations other than the default portrait orientation.

- (void)willRotateToInterfaceOrientation:(UIInterfaceOrientation)toInterfaceOrientation duration:(NSTimeInterval)duration {
    
    // hide the popover while rotating, but only if it's in use
    if (self.recentSearchesPopoverController)
    {
        [self.recentSearchesPopoverController dismissPopoverAnimated:NO];
    }
}

- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)fromInterfaceOrientation {
    
    // bring back the popover after rotating, but only if it's in use
    if (self.recentSearchesPopoverController)
    {
        [self.recentSearchesPopoverController presentPopoverFromRect:self.searchBar.bounds
                                                              inView:self.searchBar
                                            permittedArrowDirections:UIPopoverArrowDirectionAny
                                                            animated:NO];
    }
}

@end
