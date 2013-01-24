//
//  XmlParser.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 11/7/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "DayTemperature.h"
#import "Temperature.h"


@interface XmlParser : NSOperation
{
        NSURL *targetURL;
      Temperature *temp;
}
@property(retain,nonatomic) NSURL *targetURL;

@property(retain,nonatomic) Temperature *temp;

@end
