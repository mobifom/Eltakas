//
//  DBManager.m
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/24/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "DBManager.h"

@implementation DBManager
@synthesize managedObjectContext;

static DBManager* _sharedDBManager = nil;

+(DBManager*)sharedDBManager
{
	@synchronized([DBManager class])
	{
		if (!_sharedDBManager)
			_sharedDBManager = [[self alloc] init];
        
		return _sharedDBManager;
	}
    
	return nil;
}
	

-(NSEntityDescription*)createTemperature
{
    NSEntityDescription *tempEntity = [NSEntityDescription insertNewObjectForEntityForName:@"Temperature" inManagedObjectContext:managedObjectContext];
    NSEntityDescription *day1Entity = [NSEntityDescription insertNewObjectForEntityForName:@"DayTemperature" inManagedObjectContext:managedObjectContext];
    NSEntityDescription *day2Entity = [NSEntityDescription insertNewObjectForEntityForName:@"DayTemperature" inManagedObjectContext:managedObjectContext];
    NSEntityDescription *day3Entity = [NSEntityDescription insertNewObjectForEntityForName:@"DayTemperature" inManagedObjectContext:managedObjectContext];
    NSEntityDescription *day4Entity = [NSEntityDescription insertNewObjectForEntityForName:@"DayTemperature" inManagedObjectContext:managedObjectContext];
    NSEntityDescription *day5Entity = [NSEntityDescription insertNewObjectForEntityForName:@"DayTemperature" inManagedObjectContext:managedObjectContext];

    NSError *error = nil;
    if(isOfflineSupport == YES){
        [self.managedObjectContext save:&error];
    }

    ((Temperature*)tempEntity).day1 = (DayTemperature*)day1Entity;
    ((Temperature*)tempEntity).day2 = (DayTemperature*)day2Entity;
    ((Temperature*)tempEntity).day3 = (DayTemperature*)day3Entity;
    ((Temperature*)tempEntity).day4 = (DayTemperature*)day4Entity;
    ((Temperature*)tempEntity).day5 = (DayTemperature*)day5Entity;
    
    return tempEntity;
}

-(NSEntityDescription*)createCity
{
    
    NSEntityDescription *cityEntity = [NSEntityDescription insertNewObjectForEntityForName:@"City"  inManagedObjectContext:managedObjectContext];
    
//    ((City*)cityEntity).temperature = nil;
    
//    NSError *error = nil;
  //  [self.managedObjectContext save:&error];
    
    return cityEntity;
}



-(Temperature*)getTemperature:(City*)city
{
    NSEntityDescription *tempEntity=nil;

    if(isOnline==YES&&(city==nil||isOfflineSupport==NO))
    {
        tempEntity = [self createTemperature];
        [tempEntity setValue:city forKey:@"city"];
    }else if(city!=nil&&isOfflineSupport==YES)
    {
        tempEntity = [NSEntityDescription entityForName:@"Temperature" inManagedObjectContext:managedObjectContext];
        NSPredicate *predicate=[NSPredicate predicateWithFormat:@"city = %@", city];
        NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
        
        [fetchRequest setEntity:tempEntity];
        [fetchRequest setFetchBatchSize:1];
        [fetchRequest setPredicate:predicate];
        
        NSError *error = nil;
        
        NSArray *tempArray =  [managedObjectContext executeFetchRequest:fetchRequest error:&error];
        
        if([tempArray count]<=0)
        {
            tempEntity = [self createTemperature];
            [tempEntity setValue:city forKey:@"city"];

        }
        else
            tempEntity = (NSEntityDescription*) [tempArray objectAtIndex:0];
    }
    return (Temperature*)tempEntity;
}



-(City*)getNewCopyOfCity:(City*)city
{
    NSEntityDescription *cityEntity=nil;
    
    cityEntity = [NSEntityDescription entityForName:@"City" inManagedObjectContext:managedObjectContext];
    NSPredicate *predicate=[NSPredicate predicateWithFormat:@"countryName = %@ and name = %@ ", city.countryName,city.name];
    
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
        
        [fetchRequest setEntity:cityEntity];
        [fetchRequest setFetchBatchSize:1];
        [fetchRequest setPredicate:predicate];
        
        NSError *error = nil;
        
        NSArray *cityArray =  [managedObjectContext executeFetchRequest:fetchRequest error:&error];
        
        cityEntity = (NSEntityDescription*) [cityArray objectAtIndex:0];
    return (City*)cityEntity;
}

- (NSFetchedResultsController *)prepareSearchFetchedResultsController:(NSString*)srchbar
{
            NSPredicate *predicate=[NSPredicate predicateWithFormat:@"name BEGINSWITH %@", srchbar ];
            
            NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
            
            [fetchRequest setPredicate:predicate];
            
            // Edit the entity name as appropriate.
            NSEntityDescription *entity = [NSEntityDescription entityForName:@"City" inManagedObjectContext:managedObjectContext];
            [fetchRequest setEntity:entity];
            [fetchRequest setFetchBatchSize:20];
            // Edit the sort key as appropriate.
            NSSortDescriptor *sortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"name" ascending:YES];
            NSSortDescriptor *arabicDescriptor = [[NSSortDescriptor alloc] initWithKey:@"countryName" ascending:NO];
            NSArray *sortDescriptors = [[NSArray alloc] initWithObjects:arabicDescriptor,sortDescriptor, nil];
            [fetchRequest setSortDescriptors:sortDescriptors];
            // Edit the section name key path and cache name if appropriate.
            // nil for section name key path means "no sections".
            NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:managedObjectContext sectionNameKeyPath:nil cacheName:@"RootSearch"];
            
            //NSLog(@"In search ");
             
        return aFetchedResultsController;
}
- (NSFetchedResultsController *)preparePreferencesFetchedResultsController
{
    
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
	
	NSEntityDescription *entity = [NSEntityDescription entityForName:@"Preferences" inManagedObjectContext:managedObjectContext];
	[fetchRequest setEntity:entity];
	[fetchRequest setFetchBatchSize:20];
	
	
    // Create the sort descriptors array.
	
    NSSortDescriptor *cityNameDescriptor = [[NSSortDescriptor alloc] initWithKey:@"city.name" ascending:YES];
	
    NSArray *sortDescriptors = [[NSArray alloc] initWithObjects:cityNameDescriptor, nil];
	
    [fetchRequest setSortDescriptors:sortDescriptors];
	
    
	NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:managedObjectContext sectionNameKeyPath:nil cacheName:@"RootPreferences"];

    return aFetchedResultsController;

}

-(Boolean)isCityInPreferences:(City*)city
{
    NSEntityDescription *tempEntity= [NSEntityDescription entityForName:@"Preferences" inManagedObjectContext:managedObjectContext];
    NSPredicate *predicate=[NSPredicate predicateWithFormat:@"city = %@", city];
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
        
        [fetchRequest setEntity:tempEntity];
        [fetchRequest setFetchBatchSize:1];
        [fetchRequest setPredicate:predicate];
        
        NSError *error = nil;
        
        NSArray *tempArray =  [managedObjectContext executeFetchRequest:fetchRequest error:&error];
        
        if(tempArray==nil||[tempArray count]<=0)
        {
            return NO;
        }
        else
            return YES;
}


-(Preferences*)getPreferenceOfCity:(City*)city
{
    NSEntityDescription *tempEntity= [NSEntityDescription entityForName:@"Preferences" inManagedObjectContext:managedObjectContext];
    NSPredicate *predicate=[NSPredicate predicateWithFormat:@"city = %@", city];
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
    
    [fetchRequest setEntity:tempEntity];
    [fetchRequest setFetchBatchSize:1];
    [fetchRequest setPredicate:predicate];
    
    NSError *error = nil;
    
    NSArray *tempArray =  [managedObjectContext executeFetchRequest:fetchRequest error:&error];
    
    if(tempArray==nil||[tempArray count]<=0)
    {
        return nil;
    }
    else
        return [tempArray objectAtIndex:0];
}



-(void)addCityToPreferences:(City*)city
{
    NSError *error = nil;

    Preferences *preferences = (Preferences *) [NSEntityDescription insertNewObjectForEntityForName:@"Preferences" inManagedObjectContext:self.managedObjectContext];
    preferences.city=city;
    
    if (![self.managedObjectContext save:&error]) {
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
        //  abort();
    }
}

-(void)saveTemperature:(Temperature*)temp 
{
    if(temp.city!=nil&&isOfflineSupport==YES)
    {
        Preferences *preference = [self getPreferenceOfCity:temp.city];
        if(preference!=nil)
        {
            preference.temperature = temp;
            NSError *error = nil;
            if (![self.managedObjectContext save:&error]) {
                NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
            //  abort();
            }
        }
    }
}

-(void)saveCity:(City*)city
{
    if(city!=nil)
    {
            NSError *error = nil;
            if (![self.managedObjectContext save:&error]) {
                NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
                //  abort();
            }
    }

}

@end
