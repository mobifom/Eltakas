//
//  Global.m
//  ContentApplication
//
//  Created by Mohamed Hamdi on 3/17/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "Global.h"

@implementation Global

    BOOL isOnline=YES;
    BOOL isAdsDisabled=NO;
    BOOL isOfflineSupport=NO;
    BOOL IS_IPHONE5;

    NSString  *deviceType;

    NSString *imagesPostfix;

    NSUserDefaults *userDefs ;

    NSArray *iosVersion ;


    int adsTagId=100;
    int progressHudTagId=200;
    int interstitialTagId=500;

    int tableTagId=115;

    double delayInSeconds = 22;

    NSString *sharingText = @"أنا أستخدم برنامج  الطقس  للأيفون و الاباد. حمله من متجر أبل الآن http://bit.ly/eltakas";

@end
