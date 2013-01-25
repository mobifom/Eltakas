//
//  CustomUITabBarController.m
//  Eltakas
//
//  Created by Mohamed Hamdi on 7/16/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import "CustomUITabBarController.h"



@implementation CustomUITabBarController

@synthesize btn1, btn2, btn3, btn4;

- (void)viewDidAppear:(BOOL)animated {
    [super viewWillAppear:animated];	
//	[self hideTabBar];
}

- (void)hideTabBar
{
	for(UIView *view in self.view.subviews)
	{
		if([view isKindOfClass:[UITabBar class]])
		{
			view.hidden = YES;
			break;
		}
	}
}

- (void)hideNewTabBar 
{
    self.btn1.hidden = 1;
    self.btn2.hidden = 1;
    self.btn3.hidden = 1;
    self.btn4.hidden = 1;
}

- (void)showNewTabBar 
{
    self.btn1.hidden = 0;
    self.btn2.hidden = 0;
    self.btn3.hidden = 0;
    self.btn4.hidden = 0;
}

-(void)addCustomElements
{
	// Initialise our two images
	UIImage *btnImage = [UIImage imageNamed:@"about.png"];
	UIImage *btnImageSelected = [UIImage imageNamed:@"about-active.png"];
	
	self.btn1 = [UIButton buttonWithType:UIButtonTypeCustom]; //Setup the button
	[btn1 setBackgroundImage:btnImage forState:UIControlStateNormal]; // Set the image for the normal state of the button
	[btn1 setBackgroundImage:btnImageSelected forState:UIControlStateSelected]; // Set the image for the selected state of the button
	[btn1 setTag:0]; // Assign the button a "tag" so when our "click" event is called we know which button was pressed.
	[btn1 setSelected:true]; // Set this button as selected (we will select the others to false as we only want Tab 1 to be selected initially
	
	// Now we repeat the process for the other buttons
	btnImage = [UIImage imageNamed:@"favorite.png"];
	btnImageSelected = [UIImage imageNamed:@"favorite-active.png"];
	self.btn2 = [UIButton buttonWithType:UIButtonTypeCustom];
	[btn2 setBackgroundImage:btnImage forState:UIControlStateNormal];
	[btn2 setBackgroundImage:btnImageSelected forState:UIControlStateSelected];
	[btn2 setTag:1];
	
	btnImage = [UIImage imageNamed:@"search.png"];
	btnImageSelected = [UIImage imageNamed:@"search-active.png"];
	self.btn3 = [UIButton buttonWithType:UIButtonTypeCustom];
	[btn3 setBackgroundImage:btnImage forState:UIControlStateNormal];
	[btn3 setBackgroundImage:btnImageSelected forState:UIControlStateSelected];
	[btn3 setTag:2];
	
	btnImage = [UIImage imageNamed:@"temprature.png"];
	btnImageSelected = [UIImage imageNamed:@"temprature-active.png"];
	self.btn4 = [UIButton buttonWithType:UIButtonTypeCustom];
	[btn4 setBackgroundImage:btnImage forState:UIControlStateNormal];
	[btn4 setBackgroundImage:btnImageSelected forState:UIControlStateSelected];
	[btn4 setTag:3];
    
    
    if(IS_IPHONE5) {
        btn1.frame = CGRectMake(0, 498, 80, 50); // Set the frame (size and position) of the button)
        btn2.frame = CGRectMake(80, 498, 80, 50);
        btn3.frame = CGRectMake(160, 498, 80, 50);
        btn4.frame = CGRectMake(240, 498, 80, 50);
    } else {
        btn1.frame = CGRectMake(0, 410, 80, 50); // Set the frame (size and position) of the button)
        btn2.frame = CGRectMake(80, 410, 80, 50);
        btn3.frame = CGRectMake(160, 410, 80, 50);
        btn4.frame = CGRectMake(240, 410, 80, 50);
    }
    
	
	// Add my new buttons to the view
	[self.view addSubview:btn1];
	[self.view addSubview:btn2];
	[self.view addSubview:btn3];
	[self.view addSubview:btn4];
    
    [self selectTab: 3];

	
	// Setup event handlers so that the buttonClicked method will respond to the touch up inside event.
	[btn1 addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
	[btn2 addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
	[btn3 addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
	[btn4 addTarget:self action:@selector(buttonClicked:) forControlEvents:UIControlEventTouchUpInside];
}

- (void)buttonClicked:(id)sender
{
	int tagNum = [sender tag];
	[self selectTab:tagNum];
}

- (void)selectTab:(int)tabID
{
	switch(tabID)
	{
		case 0:
			[btn1 setSelected:true];
			[btn2 setSelected:false];
			[btn3 setSelected:false];
			[btn4 setSelected:false];
			break;
		case 1:
			[btn1 setSelected:false];
			[btn2 setSelected:true];
			[btn3 setSelected:false];
			[btn4 setSelected:false];
			break;
		case 2:
			[btn1 setSelected:false];
			[btn2 setSelected:false];
			[btn3 setSelected:true];
			[btn4 setSelected:false];
			break;
		case 3:
			[btn1 setSelected:false];
			[btn2 setSelected:false];
			[btn3 setSelected:false];
			[btn4 setSelected:true];
			break;
	}	
	
	self.selectedIndex = tabID;
	
	
}

- (void)dealloc {
	[btn1 release];
	[btn2 release];
	[btn3 release];
	[btn4 release];
	
    [super dealloc];
}

@end
