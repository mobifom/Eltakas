//
//  CustomTabBarItem.m
//  Eltakas
//
//  Created by Mohamed Hamdi on 7/16/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import "CustomTabBarItem.h"


@implementation CustomTabBarItem

@synthesize customHighlightedImage;
@synthesize customStdImage;


-(UIImage *) selectedImage
{
    return self.customHighlightedImage;
}

-(UIImage *) unselectedImage
{
    return self.customStdImage;
}

-(void) setDefaultImages:(NSString*) defaultImage highLighted:(NSString*) highLightedImage
{
	customStdImage = [UIImage imageNamed:defaultImage];
	customHighlightedImage = [UIImage imageNamed:highLightedImage];
}

@end
