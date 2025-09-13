//
//  Global.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 3/17/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <Foundation/Foundation.h>

#define FLURRY_IPHONE_KEY		@"WCKRPGIA6PKYV3ZQILNJ"
#define FLURRY_IPAD_KEY         @"GR9C7HC4PRHYH5ZMPKTB"		

#define MOPUB_IPHONE_KEY       @"ca-app-pub-1116269890820900/1293919671"
#define MOPUB_IPAD_KEY         @"ca-app-pub-1116269890820900/1293919671"

#define MOPUB_IPHONE_INTERSTITIAL_KEY  @"ca-app-pub-1116269890820900/2770652875"
#define MOPUB_IPAD_INTERSTITIAL_KEY  @"ca-app-pub-1116269890820900/2770652875"

#define IS_WIDESCREEN (fabs((double)[[UIScreen mainScreen]bounds].size.height - (double)568) < DBL_EPSILON)


#define APP_STORE_URL           @"http://bit.ly/eltakas"

#define FACEBOOK_APP_ID         @"300669193358288"
#define FACEBOOK_APP_SECRET     @"8a746a81b2b5302181cd5c97fa605012"

#define WEATHER_GRAPPER_PROXY     @"http://eltakas.info/service/v1/weather/getCityWeather?cityId="
#define WEATHER_GRAPPER_PROXY_ISO_CODE     @"http://eltakas.info/service/v1/weather/getCityWeatherByLatLong?"




//#define WEATHER_GRAPPER_PROXY     @"http://192.168.1.4:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeather?cityId="

//#define WEATHER_GRAPPER_PROXY_ISO_CODE     @"http://192.168.1.4:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeatherByLatLong?"




//#define PUSH_NOTIFICATION_CENTER_SERVER     @"http://192.168.2.130:8080/PushNotificationManager/"


#define PUSH_NOTIFICATION_CENTER_SERVER     @"http://eltakas.info/PushNotificationManager/"


#define APPLICATION_NAME @"ELTAKAS"

//#define WEATHER_GRAPPER_PROXY     @"http://192.168.2.130:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeather?cityId="
//#define WEATHER_GRAPPER_PROXY_ISO_CODE     @"http://192.168.2.130:8080/WeatherOnlineGrapper/service/v1/weather/getCityWeatherByLatLong?"

#define TWITTER_CONSUMER_KEY    @"PzkZj9g57ah2bcB58mD4Q"
#define TWITTER_CONSUMER_SECRET @"OvogWpara8xybjMUDGcLklOeZSF12xnYHLE37rel2g"

#define REMOVE_ADS_KEY          @"com.mobifom.eltakasShow.removeAds"
#define OFFLINE_SUPPORT_KEY          @"com.mobifom.eltakasShow.offlineSupport"

#define DETECTED_USER_LOCATION          @"eltakasLatestDetectedLocation"

extern BOOL isOnline;
extern BOOL isAdsDisabled;
extern BOOL isOfflineSupport;

extern NSString  *deviceType;

extern BOOL IS_IPHONE5;

extern NSUserDefaults *userDefs ;



extern int adsTagId;

extern int tableTagId;

extern double delayInSeconds;

extern int interstitialTagId;

extern NSString *imagesPostfix;

extern int progressHudTagId;
extern NSString *sharingText;

extern NSArray *iosVersion ;

@interface Global : NSObject

@end
