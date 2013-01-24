//
//  Preferences.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/15/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>

@class City, Temperature;

@interface Preferences : NSManagedObject

@property (nonatomic, retain) City *city;
@property (nonatomic, retain) Temperature *temperature;

@end
