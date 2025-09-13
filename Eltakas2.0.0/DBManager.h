//
//  DBManager.h
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/24/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "City.h"
#import "DayTemperature.h"
#import "Preferences.h"
#import "Temperature.h"

@interface DBManager : NSObject
{
    NSManagedObjectContext *managedObjectContext;
}
@property(nonatomic,retain)    NSManagedObjectContext *managedObjectContext;

-(Temperature*)getTemperature:(City*)city;

-(Boolean)isCityInPreferences:(City*)city;
-(void)addCityToPreferences:(City*)city;

-(City*)getNewCopyOfCity:(City*)city;

+(DBManager*)sharedDBManager;


-(NSEntityDescription*)createCity;
-(void)saveCity:(City*)city ;
-(void)saveTemperature:(Temperature*)temp ;


- (NSFetchedResultsController *)prepareSearchFetchedResultsController:(NSString*)srchbar;
- (NSFetchedResultsController *)preparePreferencesFetchedResultsController ;
@end
