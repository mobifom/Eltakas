//
//  XmlParser.m
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/7/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "XmlParser.h"
#import "TouchXML.h"
#import "WeatherLocationController.h"

@implementation XmlParser


@synthesize targetURL,temp;


- (void)dealloc {
    targetURL = nil;
}

- (void)main {
    @try {
		if(isOnline)
        {
            CXMLDocument *parser = [[CXMLDocument alloc] initWithContentsOfURL:targetURL options:0 error:nil];
            
            
            NSArray *errorArray = [parser nodesForXPath:@"/result/error" error:nil] ;
            if(errorArray!=nil && [errorArray count]>0)
            {
                temp = nil;
            }
            
            //forecast days
            NSArray *lowArray,*highArray,*codeArray,*dateArray;
            
            lowArray = [parser nodesForXPath:@"/result/forecast/low" error:nil];
            highArray = [parser nodesForXPath:@" /result/forecast/high" error:nil];
            codeArray = [parser nodesForXPath:@"/result/forecast/code" error:nil];
            dateArray = [parser nodesForXPath:@"/result/forecast/date" error:nil];
            
            if(lowArray ==nil ||[lowArray count]<=0||highArray==nil||[highArray count]<=0||codeArray==nil||[codeArray count]<=0||dateArray==nil||[dateArray count]<=1)
            {
                temp = nil;
            }
            
            NSNumberFormatter * numberFormatter = [[NSNumberFormatter alloc] init];
            [numberFormatter setNumberStyle:NSNumberFormatterDecimalStyle];
            
            
            //day1 data
            temp.day1.low  = [numberFormatter numberFromString:[[lowArray objectAtIndex:0] stringValue]];
            temp.day1.high  = [numberFormatter numberFromString:[[highArray objectAtIndex:0] stringValue]];
            temp.day1.code  = [numberFormatter numberFromString:[[codeArray objectAtIndex:0] stringValue]];
            temp.day1.day  = [[dateArray objectAtIndex:0] stringValue];
            //day2 data
            temp.day2.low  = [numberFormatter numberFromString:[[lowArray objectAtIndex:1] stringValue]];
            temp.day2.high  = [numberFormatter numberFromString:[[highArray objectAtIndex:1] stringValue]];
            temp.day2.code  = [numberFormatter numberFromString:[[codeArray objectAtIndex:1] stringValue]];
            temp.day2.day  = [[dateArray objectAtIndex:1] stringValue];
            
            //day3 data
            temp.day3.low  = [numberFormatter numberFromString:[[lowArray objectAtIndex:2] stringValue]];
            temp.day3.high  = [numberFormatter numberFromString:[[highArray objectAtIndex:2] stringValue]];
            temp.day3.code  = [numberFormatter numberFromString:[[codeArray objectAtIndex:2] stringValue]];
            temp.day3.day  = [[dateArray objectAtIndex:2] stringValue];
            
            //day4 data
            temp.day4.low  = [numberFormatter numberFromString:[[lowArray objectAtIndex:3] stringValue]];
            temp.day4.high  = [numberFormatter numberFromString:[[highArray objectAtIndex:3] stringValue]];
            temp.day4.code  = [numberFormatter numberFromString:[[codeArray objectAtIndex:3] stringValue]];
            temp.day4.day  = [[dateArray objectAtIndex:3] stringValue];
            
            //day5 data
            temp.day5.low  = [numberFormatter numberFromString:[[lowArray objectAtIndex:4] stringValue]];
            temp.day5.high  = [numberFormatter numberFromString:[[highArray objectAtIndex:4] stringValue]];
            temp.day5.code  = [numberFormatter numberFromString:[[codeArray objectAtIndex:4] stringValue]];
            temp.day5.day  = [[dateArray objectAtIndex:4] stringValue];
            
            
            
            temp.code =  [numberFormatter numberFromString:[[[parser nodesForXPath:@"/result/current/code" error:nil]objectAtIndex:0] stringValue]];
            
            
            temp.curTemp = [numberFormatter numberFromString:[[[parser nodesForXPath:@"/result/current/temp" error:nil]objectAtIndex:0] stringValue]];
            
            //num
            temp.windDir = [[[parser nodesForXPath:@"/result/current/windDir" error:nil]objectAtIndex:0] stringValue];
            temp.sunRise = [[[parser nodesForXPath:@"/result/current/sunRise" error:nil]objectAtIndex:0] stringValue];
            temp.sunSet = [[[parser nodesForXPath:@"/result/current/sunSet" error:nil]objectAtIndex:0] stringValue];
            temp.humidity = [[[parser nodesForXPath:@"/result/current/humidity" error:nil]objectAtIndex:0] stringValue];
            temp.dayNight = [[[parser nodesForXPath:@"/result/current/dayNight" error:nil]objectAtIndex:0] stringValue];
            temp.visibility =[[ [parser nodesForXPath:@"/result/current/visibality"  error:nil]objectAtIndex:0] stringValue];
            temp.pressure =  [[[parser nodesForXPath:@"/result/current/pressure" error:nil]objectAtIndex:0] stringValue];
            temp.windSpeed = [[[parser nodesForXPath:@"/result/current/windSpeed" error:nil]objectAtIndex:0] stringValue];
            
        }
        //    [NSThread detachNewThreadSelector:@selector(renderTemperatureData) toTarget:self withObject:nil];
    }
    @catch (NSException * e) {
        temp = nil;
        //NSLog(@"%@", GTMStackTraceFromException(e));
    }
    
    [[WeatherLocationController shared] performSelectorOnMainThread:@selector(renderTemperatureData:)
                                           withObject:temp
                                        waitUntilDone:YES];
}
@end
