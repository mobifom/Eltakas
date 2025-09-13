//
//  TemperatureController.m
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/21/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "TemperatureController.h"


@implementation TemperatureController

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    if(IS_IPHONE5)
    {
        self = [super initWithNibName:@"TemperatureController_I5" bundle:nibBundleOrNil];
    }
    else
        self = [super initWithNibName:@"TemperatureController" bundle:nibBundleOrNil];
    
    if (self) {
        // Custom initialization
    }
    
    [super initialize];
    
    return self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    if(IS_IPHONE5)
    {
        fiveDaysBtn.frame = CGRectMake(69, 410, 90, 23);
        
        todayBtn.frame = CGRectMake(159, 410, 90, 23);
    }
    
    
    [self initAdsView];
    self.navigationController.navigationBarHidden=YES;

//    [self startLocationManager];
    // Do any additional setup after loading the view from its nib.
}

- (IBAction) todaysAction:(id)sender
{
    [self.todayView setHidden:NO];
    [self.forecastView setHidden:YES];
    
    [self.todayBtn setSelected:YES];
    [self.fiveDaysBtn setSelected:NO];
}
- (IBAction) fiveDaysAction:(id)sender
{
    [self.todayView setHidden:YES];
    [self.forecastView setHidden:NO];
    
    [self.todayBtn setSelected:NO];
    [self.fiveDaysBtn setSelected:YES];
}


- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
