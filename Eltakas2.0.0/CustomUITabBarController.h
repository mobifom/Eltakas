//
//  CustomUITabBarController.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 7/16/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>


@interface CustomUITabBarController: UITabBarController {
	UIButton *btn1;
	UIButton *btn2;
	UIButton *btn3;
	UIButton *btn4;
}

@property (nonatomic, retain) UIButton *btn1;
@property (nonatomic, retain) UIButton *btn2;
@property (nonatomic, retain) UIButton *btn3;
@property (nonatomic, retain) UIButton *btn4;

-(void) hideTabBar;
-(void) addCustomElements;
-(void) selectTab:(int)tabID;

-(void) hideNewTabBar;
//-(void) ShowNewTabBar;

@end
