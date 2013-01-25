//
//  WeatherLocationHandler.h
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/21/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CoreLocation/CoreLocation.h>
#import <MapKit/MapKit.h>
#import "LocationGetter.h"
#import "Reachability.h"
#import "DBManager.h"

@interface WeatherLocationController : UIViewController <CLLocationManagerDelegate>
{
CLLocation *lastKnownLocation;

LocationGetter *locationGetter;
        
CLLocationManager *locationManager;

    NSMutableData* responseData;
    
    DBManager *dbManager;
    
    Temperature *currentTemperature;
    
    City *currentCity;
    
    NSString *latestWoeId;
    
    NSString *detectedCityData;
    
    UIView *todayView,*forecastView;
    UIButton *todayBtn,*fiveDaysBtn;
    UIImageView *currentIconImg,*day1IconImg,*day2IconImg,*day3IconImg,*day4IconImg,*day5IconImg,
                *day3Img,*day4Img,*day5Img;
    UILabel *currentTimeLbl,*cityLbl,*countryLbl,*curTempLbl,*curMinLbl,*curMaxLbl,*curDescLbl,
    *windLbl,*visiablityLbl,*humdityLbl,*pressureLbl,*sunriseLbl,*sundownLbl,
    *forecastTimeLbl,*forecastCityLbl,*forecastCountryLbl,
    *day1DescLbl,*day1MinLbl,*day1MaxLbl,
    *day2DescLbl,*day2MinLbl,*day2MaxLbl,
    *day3DescLbl,*day3MinLbl,*day3MaxLbl,
    *day4DescLbl,*day4MinLbl,*day4MaxLbl,
    *day5DescLbl,*day5MinLbl,*day5MaxLbl;
    
    NSString *detectedCity,*detectedCountry;

    NSDictionary *dayCodesImagesMapping,*nightCodesImagesMapping;
    NSOperationQueue *queue;
    
    NSArray *isoCodeArr;
}

+ (id)shared;

@property(retain,nonatomic)     CLLocation *lastKnownLocation;
@property (retain, nonatomic) NSMutableData* responseData;
@property (retain, nonatomic)     DBManager *dbManager;

@property (retain, nonatomic) IBOutlet UIImageView  *currentIconImg,*day1IconImg,*day2IconImg,
                                                    *day3IconImg,*day4IconImg,*day5IconImg
                                                    ,*day3Img,*day4Img,*day5Img;
@property (retain, nonatomic) IBOutlet UIButton *todayBtn,*fiveDaysBtn;

@property (retain, nonatomic) IBOutlet     UIView *todayView,*forecastView;
@property (retain, nonatomic) IBOutlet  UILabel *currentTimeLbl,*cityLbl,*countryLbl,*curTempLbl,
                                                *curMinLbl,*curMaxLbl,*curDescLbl,
                                                *windLbl,*visiablityLbl,*humdityLbl,*pressureLbl,
                                                *sunriseLbl,*sundownLbl,
                                        *forecastTimeLbl,*forecastCityLbl,*forecastCountryLbl,
                                        *day1DescLbl,
                                                *day1MinLbl,*day1MaxLbl,*day2DescLbl,
                                                *day2MinLbl,*day2MaxLbl,*day3DescLbl,
                                                *day3MinLbl,*day3MaxLbl,*day4DescLbl,
                                                *day4MinLbl,*day4MaxLbl,*day5DescLbl,
                                                *day5MinLbl,*day5MaxLbl;


-(void)initialize;

-(void)startLocationManager;
-(NSString*)getCityWeatherId:(double) lat longitude:(double)lon;
-(void)loadWeatherData:(NSString*)weoid;
-(void)loadDetectedCityWeather;
-(void)loadCityWeatherData:(City*)city;

-(NSString*)getConditionIcon:(NSNumber*)conditionCode dayIndicator:(NSString*)dayCode;
-(NSString*) getConditionDesription:(NSString*)dayNight conditionCode:(NSNumber*)code;

-(void)renderTemperatureData:(Temperature*)temp;

- (IBAction) refreshWeatherBtnPressed:(id)sender ;


-(int) getNextDay:(int)day;

-(int) getWeekDay:(NSString*)dateString;

-(BOOL)isArabicCity:(NSString*)isoCode;              

@end
