//
//  City.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/15/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>

@class Temperature;

@interface City : NSManagedObject

@property (nonatomic, retain) NSString * countryName;
@property (nonatomic, retain) NSNumber * latitude;
@property (nonatomic, retain) NSNumber * longitude;
@property (nonatomic, retain) NSString * name;
@property (nonatomic, retain) NSString * weoid;
@property (nonatomic, retain) Temperature *temperature;

@end
