//
//  IphoneContainerController.h
//  ArabicMaps
//
//  Created by Mohamed Hamdi on 4/14/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CustomUITabBarController.h"
#import "TemperatureController.h"
#import "DBManager.h"

@interface IphoneContainerController : UIViewController
{
    CustomUITabBarController *tabBarController;
    TemperatureController *temperatureController;
    DBManager *dbManager;
}
@property(nonatomic,retain) IBOutlet   CustomUITabBarController *tabBarController;
@property(nonatomic,retain)    TemperatureController *temperatureController;
@property(nonatomic,retain)     DBManager *dbManager;
-(void)loadCityTemperature:(City*)city;
@end
