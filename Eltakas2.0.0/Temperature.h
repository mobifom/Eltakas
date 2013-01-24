//
//  Temperature.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/15/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>

@class City, DayTemperature;

@interface Temperature : NSManagedObject

@property (nonatomic, retain) NSNumber * code;
@property (nonatomic, retain) NSNumber * curTemp;
@property (nonatomic, retain) NSString * dayNight;
@property (nonatomic, retain) NSString * humidity;
@property (nonatomic, retain) NSString * pressure;
@property (nonatomic, retain) NSString * sunRise;
@property (nonatomic, retain) NSString * sunSet;
@property (nonatomic, retain) NSString * updateTime;
@property (nonatomic, retain) NSString * visibility;
@property (nonatomic, retain) NSString * windDir;
@property (nonatomic, retain) NSString * windSpeed;
@property (nonatomic, retain) City *city;
@property (nonatomic, retain) DayTemperature *day1;
@property (nonatomic, retain) DayTemperature *day2;
@property (nonatomic, retain) DayTemperature *day3;
@property (nonatomic, retain) DayTemperature *day4;
@property (nonatomic, retain) DayTemperature *day5;

@end
