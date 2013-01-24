//
//  DayTemperature.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/15/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreData/CoreData.h>


@interface DayTemperature : NSManagedObject

@property (nonatomic, retain) NSNumber * code;
@property (nonatomic, retain) NSString * day;
@property (nonatomic, retain) NSNumber * high;
@property (nonatomic, retain) NSNumber * low;

@end
