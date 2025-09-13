//
//  IphoneContainerController.m
//  ArabicMaps
//
//  Created by Mohamed Hamdi on 4/14/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "IphoneContainerController.h"
#import "SearchCityViewController.h"
#import "PreferencesViewController.h"
#import "AboutViewController.h"

@implementation IphoneContainerController
@synthesize tabBarController,temperatureController;

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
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
    self.navigationController.navigationBarHidden=YES;
   
    self.tabBarController = [CustomUITabBarController new];
 //   self.tabBarController.tabBar.frame =  CGRectMake(0, 430, 320, 50);
    
    
    if(IS_IPHONE5) {
        self.tabBarController.view.frame =CGRectMake(0, 0, 320, 548);
        self.tabBarController.tabBar.frame =  CGRectMake(0, 518, 320, 50);
        
    } else {
        self.tabBarController.view.frame =CGRectMake(0, 0, 320, 460);
        self.tabBarController.tabBar.frame =  CGRectMake(0, 430, 320, 50);
    }
    
    
     temperatureController = [[TemperatureController alloc]init];
  //  [mapViewController initTabBarItem:@"map" selectedImage:@"map-active"];

    SearchCityViewController *searchCityViewController = [[SearchCityViewController alloc]init];
    searchCityViewController.iphoneContainerController = self;
    //[searchCityController initTabBarItem:@"search" selectedImage:@"search-active"];

    PreferencesViewController *preferencesViewController = [[PreferencesViewController alloc]init];
    preferencesViewController.iphoneContainerController = self;
//    [countryListController initTabBarItem:@"cities" selectedImage:@"cities-active"];
    
    AboutViewController *aboutViewController = [[AboutViewController alloc]init];
 //   [aboutViewController initTabBarItem:@"about" selectedImage:@"about-active"];
    
//    self.tabBarController.viewControllers =[NSArray arrayWithObjects:aboutViewController,countryListController,searchCityController,temperatureController, nil];
  
   
   // NSLog(@"%f",[ [ UIScreen mainScreen ] bounds ].size.height );
    self.tabBarController.viewControllers =[NSArray arrayWithObjects:
                                             aboutViewController,
                                            preferencesViewController,
                                           searchCityViewController,
                                             temperatureController, nil];
    
    [tabBarController addCustomElements];

    [self.view addSubview: tabBarController.view];

    [self.tabBarController selectTab: 3];
    
    [temperatureController startLocationManager];
    
    // Do any additional setup after loading the view from its nib.
}

-(void)loadCityTemperature:(City*)city
{
    if(!isOnline&&([self isOfflineSupportEnabled]==NO||city.temperature==nil))
    {
        if ([[iosVersion objectAtIndex:0] intValue] >= 8)
        {
            // Alert style
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"لا يوجد اتصال بالانترنت"    message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث" preferredStyle:UIAlertControllerStyleAlert];
            
            
            UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            }];
            
            // Add actions to the controller so they will appear
            [alert addAction:doNothingAction];
            
            // Finally present the action
            [self presentViewController:alert animated:YES completion:nil];
        }
        else
        {
            
        UIAlertView *myAlert = [[UIAlertView alloc]
								initWithTitle:@"لا يوجد اتصال بالانترنت"  message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث"
								delegate:self
								cancelButtonTitle:@"متابعة"
								otherButtonTitles:nil];
		[myAlert show];
        }
    }
    else{
        
        
        [self.tabBarController selectTab: 3];
        [self.temperatureController loadCityWeatherData:city];

    }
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
