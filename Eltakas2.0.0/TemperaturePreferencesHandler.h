	//
//  WeatherConditions.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 5/14/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "TouchXML.h"
#import "EltakasAppDelegate.h"

@class EltakasAppDelegate;


@interface TemperaturePreferencesHandler : NSObject {
	EltakasAppDelegate  *eltakasAppDelegate;	
	NSArray *conditionImageArray,*weekDays;

}
@property (nonatomic, retain) NSArray *conditionImageArray;
@property (nonatomic, retain) NSArray *weekDays ;

@property (nonatomic, retain) 	EltakasAppDelegate  *eltakasAppDelegate;	


- (Temperature*)handleTemperaturePreferences:(City *)city ;
- (Temperature*)handleTemperaturePreferences:(NSString *)query cityName:(NSString*)ciName countryName:(NSString*)coName;
- (void)getTemperatureQuery:(NSString *)query temperature:(Temperature*)temp;
-(int) convertTemperatureToCelsius:(int) fahrenheit;
-(NSString*) getCurrentLocalDateTime;
-(Boolean)isInternetAvailable;
-(void)loadCitiesTemperature:(NSArray*)citiesArray;
-(int)getWeekDay:(NSString*) day  nextIndex:(int) requiredIndex;

-(BOOL)isCurrentLocationInFavourite;
-(NSString*) getUserCurrentLocationDetails;


@end