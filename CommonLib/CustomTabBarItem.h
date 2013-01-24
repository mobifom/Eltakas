//
//  CustomTabBarItem.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 7/16/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>


@interface CustomTabBarItem : UITabBarItem  
{
	UIImage *customHighlightedImage;
	UIImage *customStdImage;
}
-(void) setDefaultImages:(NSString*) defaultImage highLighted:(NSString*) highLightedImage;
@property (nonatomic, retain) UIImage *customHighlightedImage;
@property (nonatomic, retain) UIImage *customStdImage;

@end
