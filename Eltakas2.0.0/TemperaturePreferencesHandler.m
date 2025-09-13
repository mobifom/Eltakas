//
//  WeatherConditions.m
//  Eltakas
//
//  Created by Mohamed Hamdi on 5/14/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import "TemperaturePreferencesHandler.h"
#import "TouchXML.h"
#import "Reachability.h"



@implementation TemperaturePreferencesHandler

@synthesize eltakasAppDelegate,weekDays,conditionImageArray;

- (id) init
{
	self = [super init];
	if (self != nil) {
		self.conditionImageArray = [NSArray arrayWithObjects:@"",@"sunny.gif",@"mostly_sunny.gif",@"partly_cloudy.gif",@"mostly_cloudy.gif",@"chance_of_storm.gif",@"rain.gif",@"chance_of_rain.gif",@"chance_of_snow.gif",@"cloudy.gif",@"mist.gif",@"storm.gif",@"thunderstorm.gif",@"chance_of_tstorm.gif",@"sleet.gif",@"snow.gif" ,@"icy.gif",@"dust.gif",@"fog.gif",@"smoke.gif",@"haze.gif",@"flurries.gif",nil];
		self.weekDays=[NSArray arrayWithObjects:@"",@"Sat",@"Sun",@"Mon",@"Tue",@"Wed",@"Thu",@"Fri",nil];

	}
	return self;
}

-(void)loadCitiesTemperature:(NSArray*)citiesArray
{
	NSError *error = nil;	
	//NSLog(@"array size =  %i",[citiesArray count]);
	int i=0;
	for (NSManagedObject* cityManagedObject in [citiesArray reverseObjectEnumerator])
	{
		
		City *city = (City*)[cityManagedObject valueForKey:@"city"];
		Temperature *temp ;	

		if(city.temperature ==nil)
		{
			temp = (Temperature *) [NSEntityDescription insertNewObjectForEntityForName:@"Temperature" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
			city.temperature = temp;
			temp.city = city;
		}
		else {
			temp = city.temperature;
		}
		temp.cityName = city.name;		

		[self getTemperatureQuery:[NSString stringWithFormat:@"%i,%i",[city.latitude intValue],[city.longitude intValue]] temperature:temp];
		
		if (![self.eltakasAppDelegate.managedObjectContext save:&error]) {		
			NSLog(@"Unresolved error %@, %@", error, [error userInfo]);		
			//  abort();		
		} 
		i++;		
	}
}


- (Temperature*)handleTemperaturePreferences:(City *)city 
{
		NSError *error = nil;
		
		NSPredicate *predicate=[NSPredicate predicateWithFormat:@"city.name = %@", city.name];	
		NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
		
		NSEntityDescription *entity = [NSEntityDescription entityForName:@"Preferences" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
		[fetchRequest setEntity:entity];
		[fetchRequest setFetchBatchSize:1];
		[fetchRequest setPredicate:predicate];
		
		NSArray *preferencesArray =  [self.eltakasAppDelegate.managedObjectContext executeFetchRequest:fetchRequest error:&error];
	
		if([preferencesArray count]<=0)
		{
			Preferences *preferences = (Preferences *) [NSEntityDescription insertNewObjectForEntityForName:@"Preferences" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
			preferences.city=city;
			
			if (![self.eltakasAppDelegate.managedObjectContext save:&error]) {		
				NSLog(@"Unresolved error %@, %@", error, [error userInfo]);		
				//  abort();		
			} 
			//		[preferences release];		
		}

	//[entity release];
//	[preferencesArray release];
	
	Temperature *temp=nil;	

	if([self.eltakasAppDelegate isOfflineSupported]==YES)
	{
		entity = [NSEntityDescription entityForName:@"Temperature" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
		[fetchRequest setEntity:entity];
		
		NSArray *temperatureArray =  [self.eltakasAppDelegate.managedObjectContext executeFetchRequest:fetchRequest error:&error];
				
		if([temperatureArray count]<=0)
		{
			if(self.eltakasAppDelegate.isOnline ==YES)
			{
				temp = (Temperature *) [NSEntityDescription insertNewObjectForEntityForName:@"Temperature" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
                city.temperature=temp;
			}
		}
		else
		{
			temp = (Temperature*) [temperatureArray objectAtIndex:0];
		}
	//	[temperatureArray release];

	}
	else
	{
		if(self.eltakasAppDelegate.isOnline ==YES)
			temp = (Temperature *) [NSEntityDescription insertNewObjectForEntityForName:@"Temperature" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];
	}
	if(temp!= nil)
	{
        temp.city =city;
        
        temp.countryName = city.country.name;
        temp.cityName = city.name;            
	
		NSString *query = [NSString stringWithFormat:@"%i,%i",[city.latitude intValue],[city.longitude intValue]];

		if(self.eltakasAppDelegate.isOnline ==YES)
		{
			[self getTemperatureQuery:query temperature:temp];
	
			[self.eltakasAppDelegate.preferencesTableViewController.tableView reloadData];

		}
	
	}
//	[entity release];
//	[fetchRequest release];
		
	
	return temp;
}
- (Temperature*)handleTemperaturePreferences:(NSString *)query cityName:(NSString*)ciName countryName:(NSString*)coName
{
	Temperature *	temp = (Temperature *) [NSEntityDescription insertNewObjectForEntityForName:@"Temperature" inManagedObjectContext:self.eltakasAppDelegate.managedObjectContext];

	temp.countryName = coName;
	temp.cityName = ciName;
	[self getTemperatureQuery:query temperature:temp];
	
	return temp;		
}


- (void)getTemperatureQuery:(NSString *)query temperature:(Temperature*)temp
{
	@try {
		
    if (self = [super init])
    {
		
		NSLog(@"http://www.google.com/ig/api?weather=,,,%@", query);
		
		
		CXMLDocument *parser = [[[CXMLDocument alloc] initWithContentsOfURL:[NSURL URLWithString:[NSString stringWithFormat:@"http://www.google.com/ig/api?weather=,,,%@&hl=en", query]] options:0 error:nil] autorelease];
		
		NSArray *errorArray = [parser nodesForXPath:@"/xml_api_reply/weather/problem_cause" error:nil] ;
		if(errorArray!=nil && [errorArray count]>0)
		{
			temp = nil;
			return ;
		}

		
		//NSLog(@"--------%d",[[[[[parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/temp_f" error:nil] objectAtIndex:0] attributeForName:@"data"] stringValue] integerValue]);
		//NSLog(@"Cur Icon %i ,  length %i", [conditionImageArray indexOfObject:@"sunny.gif"],[conditionImageArray count] );
		
		temp.updateTime =  [self getCurrentLocalDateTime];
		
		NSArray *lowArray,*highArray,*iconArray,*dayArray;
		
		lowArray = [parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/low" error:nil];
		highArray = [parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/high" error:nil];
		iconArray = [parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/icon" error:nil];
		dayArray = [parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/day_of_week" error:nil];
		
		
		if(lowArray ==nil ||[lowArray count]<=0||highArray==nil||[highArray count]<=0||iconArray==nil||[iconArray count]<=0||dayArray==nil||[dayArray count]<=1
		   ||[[[[lowArray objectAtIndex:0] attributeForName:@"data"] stringValue]length]==0||[[[[highArray objectAtIndex:0] attributeForName:@"data"] stringValue]length]==0
		   ||[[[[iconArray objectAtIndex:0] attributeForName:@"data"] stringValue]length]==0||[[[[dayArray objectAtIndex:1] attributeForName:@"data"] stringValue]length]==0)
		{
			temp = nil;
			return;
		}

		
		temp.todayLow  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius: [[[[lowArray objectAtIndex:0] attributeForName:@"data"] stringValue] integerValue]]];						 
		temp.todayHigh  = [NSNumber numberWithInteger: [ self convertTemperatureToCelsius:[[[[highArray objectAtIndex:0] attributeForName:@"data"] stringValue] integerValue]]];
		
		
		
		NSArray *todaysIconArray = [parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/icon" error:nil] ;
		
		if(todaysIconArray!=nil&&[todaysIconArray count]>0&&[[[[todaysIconArray objectAtIndex:0] attributeForName:@"data"] stringValue]length]>0)
			temp.todayIcon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[todaysIconArray objectAtIndex:0] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];
		else {
			temp.todayIcon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[iconArray objectAtIndex:0] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];			
		}
		
		//temp.curIcon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/icon" error:nil] objectAtIndex:0] attributeForName:@"data"] stringValue] substringFromIndex:19]]];
	    
		
		if([iconArray objectAtIndex:1]!=nil&&[[[[iconArray objectAtIndex:1]attributeForName:@"data"]stringValue]length]>0)
			temp.day1Icon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[iconArray objectAtIndex:1] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];
		else {
			temp.day1Icon = temp.todayIcon;
		}

		if([iconArray objectAtIndex:2]!=nil&&[[[[iconArray objectAtIndex:2]attributeForName:@"data"]stringValue]length]>0)
			temp.day2Icon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[iconArray objectAtIndex:2] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];
		else {
			temp.day2Icon = temp.todayIcon;
		}
		
		if([iconArray objectAtIndex:3]!=nil&&[[[[iconArray objectAtIndex:3]attributeForName:@"data"]stringValue]length]>0)
			temp.day3Icon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[iconArray objectAtIndex:3] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];
		else {
			temp.day3Icon = temp.todayIcon;
		}
		
		//temp.day2Icon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/icon" error:nil] objectAtIndex:2] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];								
		//temp.day3Icon = [NSNumber numberWithInteger:[conditionImageArray indexOfObject: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/icon" error:nil] objectAtIndex:3] attributeForName:@"data"] stringValue] substringFromIndex: 19]]];

		temp.day1  = [NSNumber numberWithInteger:[self getWeekDay: [[[dayArray objectAtIndex:1] attributeForName:@"data"] stringValue] nextIndex:0]];						 
		
		if([dayArray objectAtIndex:2]!=nil&&[[[[dayArray objectAtIndex:2]attributeForName:@"data"]stringValue]length]>0)
			temp.day2 =  [NSNumber numberWithInteger:[self getWeekDay: [[[dayArray objectAtIndex:2] attributeForName:@"data"] stringValue] nextIndex:0]];						 
		else {
			temp.day2 =  [NSNumber numberWithInteger:[self getWeekDay: [[[dayArray objectAtIndex:1] attributeForName:@"data"] stringValue] nextIndex:1]];						 
		}
		
		if([dayArray objectAtIndex:3]!=nil&&[[[[dayArray objectAtIndex:3]attributeForName:@"data"]stringValue]length]>0)
			temp.day3 =  [NSNumber numberWithInteger:[self getWeekDay: [[[dayArray objectAtIndex:3] attributeForName:@"data"] stringValue] nextIndex:0]];						 
		else {
			temp.day3 =  [NSNumber numberWithInteger:[self getWeekDay: [[[dayArray objectAtIndex:1] attributeForName:@"data"] stringValue] nextIndex:2]];						 
		}
		

		//temp.day2  = [NSNumber numberWithInteger:[weekDays indexOfObject: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/day_of_week" error:nil] objectAtIndex:2] attributeForName:@"data"] stringValue] retain]]];						 						 
		//temp.day3 = [NSNumber numberWithInteger: [weekDays indexOfObject: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/day_of_week" error:nil] objectAtIndex:3] attributeForName:@"data"] stringValue] retain]]];						 						

		 if([lowArray objectAtIndex:1]!=nil&&[[[[lowArray objectAtIndex:1]attributeForName:@"data"]stringValue]length]>0)
			 temp.day1Low  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[lowArray objectAtIndex:1] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day1Low = temp.todayLow;
		} 
		
		if([lowArray objectAtIndex:2]!=nil&&[[[[lowArray objectAtIndex:2]attributeForName:@"data"]stringValue]length]>0)
			temp.day2Low  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[lowArray objectAtIndex:2] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day2Low = temp.todayLow;
		}
		
		if([lowArray objectAtIndex:3]!=nil&&[[[[lowArray objectAtIndex:3]attributeForName:@"data"]stringValue]length]>0)
			temp.day3Low  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[lowArray objectAtIndex:3] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day3Low = temp.todayLow;
		}
						 
		
		//temp.day1Low  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/low" error:nil] objectAtIndex:1] attributeForName:@"data"] stringValue] integerValue]]];						 
		//temp.day2Low  = [NSNumber numberWithInteger: [ self convertTemperatureToCelsius:[[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/low" error:nil] objectAtIndex:2] attributeForName:@"data"] stringValue] integerValue]]];						 
		//temp.day3Low  =[NSNumber numberWithInteger:[ self convertTemperatureToCelsius:  [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/low" error:nil] objectAtIndex:3] attributeForName:@"data"] stringValue] integerValue]]];						 						  
		
		
		if([highArray objectAtIndex:1]!=nil&&[[[[highArray objectAtIndex:1]attributeForName:@"data"]stringValue]length]>0)
			temp.day1High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[highArray objectAtIndex:1] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day1High = temp.todayHigh;
		} 
		
		if([highArray objectAtIndex:2]!=nil&&[[[[highArray objectAtIndex:2]attributeForName:@"data"]stringValue]length]>0)
			temp.day2High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[highArray objectAtIndex:2] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day2High = temp.todayHigh;
		}
		
		if([highArray objectAtIndex:3]!=nil&&[[[[highArray objectAtIndex:3]attributeForName:@"data"]stringValue]length]>0)
			temp.day3High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius:[[[[highArray objectAtIndex:3] attributeForName:@"data"] stringValue] integerValue]]];						 
		else
		{
			temp.day3High = temp.todayHigh;
		}
		
		
		//temp.day1High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/high" error:nil] objectAtIndex:1] attributeForName:@"data"] stringValue] integerValue]]];						 						  
		//temp.day2High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/high" error:nil] objectAtIndex:2] attributeForName:@"data"] stringValue] integerValue]]];						 						  
		//temp.day3High  = [NSNumber numberWithInteger:[ self convertTemperatureToCelsius: [[[[[parser nodesForXPath:@"/xml_api_reply/weather/forecast_conditions/high" error:nil] objectAtIndex:3] attributeForName:@"data"] stringValue] integerValue]]];						 						  						   
		
				
		NSArray *humidityArray = [parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/humidity" error:nil] ;
		if(humidityArray!=nil&&[humidityArray count]>0 &&[[[[humidityArray objectAtIndex:0] attributeForName:@"data"]stringValue]length]>0)
		{
			temp.humidity =	[[[[humidityArray objectAtIndex:0] attributeForName:@"data"] stringValue]substringFromIndex:9];			
		}			
		else {
			temp.humidity = @"غير متوفر";
		}

	
		NSArray *windArray = [parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/wind_condition" error:nil];
		if(windArray!=nil&&[windArray count]>0&&[[[[windArray objectAtIndex:0] attributeForName:@"data"]stringValue]length]>0)
		{
			temp.wind = [[[[windArray objectAtIndex:0] attributeForName:@"data"] stringValue]substringFromIndex:5];		
			//[windArray release];
		}
		else {
			temp.wind = @"غير متوفر";
		}
		
		
		
		NSArray *currentTemperature = [parser nodesForXPath:@"/xml_api_reply/weather/current_conditions/temp_f" error:nil];

		if(currentTemperature!=nil&&[currentTemperature count]>0&&[[[[currentTemperature objectAtIndex:0] attributeForName:@"data"] stringValue]length]>0)
		{
			int curTempValue= [ self convertTemperatureToCelsius:[[[[currentTemperature objectAtIndex:0] attributeForName:@"data"] stringValue] integerValue]];
			if(curTempValue!=-17)
				temp.curTemp = [NSNumber numberWithInteger: curTempValue ];
			else {
				temp.curTemp = [NSNumber numberWithInteger:([temp.todayLow integerValue]+[temp.todayHigh integerValue])/2];				
			}

			//[currentTemperature release];
		}
		else {
			temp.curTemp = [NSNumber numberWithInteger:([temp.todayLow integerValue]+[temp.todayHigh integerValue])/2];
		}
		
		//NSLog(@"finsied++++++++");
		//	NSLog(@" In fetching ==========  day3_low:%i   ,  day2_low :  %i ,  day1_low : %i,  ======= %@",[temp.day3Low integerValue],[temp.day2Low integerValue],[temp.day1Low integerValue],temp.updateTime);
		 
    }
	}
	@catch (NSException * e) {
		temp = nil;
		//NSLog(@"%@", GTMStackTraceFromException(e));
	}
	@finally {
		temp = nil;
	}
}

-(NSString*) getCurrentLocalDateTime
{
	NSDate *now = [NSDate date];
	
	NSDateFormatter *timeFormatter = [[NSDateFormatter alloc] init];
	timeFormatter.dateFormat = @"hh:mm";
	[timeFormatter setTimeZone:[NSTimeZone systemTimeZone]];
	//NSLog(@"The Current Time is %@",[timeFormatter stringFromDate:now]);
	
	
	NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
	dateFormatter.dateFormat = @"dd MMMM yyyy";
	[dateFormatter setTimeZone:[NSTimeZone systemTimeZone]];
	
	NSString * formattedDateTime = [NSString stringWithFormat:@"%@ الساعة %@",[dateFormatter stringFromDate:now],[timeFormatter stringFromDate:now]]; 	
	
	[timeFormatter release];
	[dateFormatter release];
	
	
	
	return formattedDateTime;
}

-(Boolean)isInternetAvailable
{
	Reachability *r = [Reachability reachabilityWithHostName:@"www.google.com"];
	NetworkStatus internetStatus = [r currentReachabilityStatus];
	if ((internetStatus != ReachableViaWiFi) && (internetStatus != ReachableViaWWAN)){
		return NO;
	} else{
		return YES;
	}
}

-(int) convertTemperatureToCelsius:(int) fahrenheit
{
	return (fahrenheit-32.0)/1.8;
	//return fahrenheit;
}

-(int)getWeekDay:(NSString*) day  nextIndex:(int) requiredIndex
{
	int dayIndex = [weekDays indexOfObject: day];
	if(requiredIndex==0)
		return dayIndex;
	else
		return (dayIndex+requiredIndex)%7;
	
}
-(BOOL)isCurrentLocationInFavourite
{
    if([userDefs objectForKey:DETECTED_USER_LOCATION]==nil)
        return NO;
    else
        return YES;
}
-(NSString*) getUserCurrentLocationDetails
{
    return [userDefs objectForKey:DETECTED_USER_LOCATION];
}

- (void)dealloc {
	[eltakasAppDelegate release];
	[weekDays release];
	[conditionImageArray release];
    [super dealloc];
}

@end
