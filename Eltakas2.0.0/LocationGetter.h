//
//  LocationGetter.h
//  Eltakas
//
//  Created by Mohamed Hamdi on 5/12/11.
//  Copyright 2011 Interactive Mobi. All rights reserved.
//

#import <uikit/UIKit.h>
#import <coreLocation/CoreLocation.h>

@protocol LocationGetterDelegate
@required
- (void) newPhysicalLocation:(CLLocation *)location;
@end

@interface LocationGetter : NSObject  {
    CLLocationManager *locationManager;
    id delegate;
}

- (void)startUpdates;

@property (nonatomic, retain) CLLocationManager *locationManager;
@property(nonatomic , retain) id delegate;
@end