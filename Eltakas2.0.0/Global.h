//
//  Global.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 3/17/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <Foundation/Foundation.h>

#define FLURRY_IPHONE_KEY		@"WCKRPGIA6PKYV3ZQILNJ"
#define FLURRY_IPAD_KEY         @"WCKRPGIA6PKYV3ZQILNJ"		

#define ADMOB_IPHONE_KEY       @"b8d67aff757e4467"
#define ADMOB_IPAD_KEY         @"b8d67aff757e4467"


#define IS_WIDESCREEN (fabs((double)[[UIScreen mainScreen]bounds].size.height - (double)568) < DBL_EPSILON)


#define APP_STORE_URL           @"http://bit.ly/eltakas"

#define FACEBOOK_APP_ID         @"300669193358288"
#define FACEBOOK_APP_SECRET     @"8a746a81b2b5302181cd5c97fa605012"

#define WEATHER_GRAPPER_PROXY     @"http://eltakas.info/service/v1/weather/getCityWeather?cityId="
#define WEATHER_GRAPPER_PROXY_ISO_CODE     @"http://eltakas.info/service/v1/weather/getCityWeatherByLatLong?"

//#define WEATHER_GRAPPER_PROXY     @"http://192.168.2.130:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeather?cityId="
//#define WEATHER_GRAPPER_PROXY_ISO_CODE     @"http://192.168.2.130:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeatherByLatLong?"

#define TWITTER_CONSUMER_KEY    @"PzkZj9g57ah2bcB58mD4Q"
#define TWITTER_CONSUMER_SECRET @"OvogWpara8xybjMUDGcLklOeZSF12xnYHLE37rel2g"

#define REMOVE_ADS_KEY          @"com.mobifom.eltakasShow.removeAds"
#define OFFLINE_SUPPORT_KEY          @"com.mobifom.eltakasShow.offlineSupport"

extern BOOL isOnline;
extern BOOL isAdsDisabled;
extern BOOL isOfflineSupport;

extern BOOL IS_IPHONE5;


extern int admobTagId;

extern int progressHudTagId;
extern NSString *sharingText;
@interface Global : NSObject

@end
