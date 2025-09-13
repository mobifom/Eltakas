//
//  WeatherLocationHandler.m
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/21/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "WeatherLocationController.h"
#import "TouchXML.h"
#import "JSON.h"
#import "XmlParser.h"

#define weatherUrl   @"http://weather.yahooapis.com/forecastjson?d=5&u=c&w="

@implementation WeatherLocationController

static WeatherLocationController *shared;

@synthesize lastKnownLocation,responseData;

@synthesize  currentIconImg,day1IconImg,day2IconImg,day3IconImg,day4IconImg,day5IconImg,
              day3Img,day4Img,day5Img;

@synthesize  todayBtn,fiveDaysBtn,todayView,forecastView;;

@synthesize currentTimeLbl,cityLbl,countryLbl,curTempLbl,curMinLbl,curMaxLbl,curDescLbl,
    forecastTimeLbl,forecastCityLbl,forecastCountryLbl,
            windLbl,visiablityLbl,humdityLbl,pressureLbl,sunriseLbl,sundownLbl,day1DescLbl,
            day1MinLbl,day1MaxLbl,day2DescLbl,day2MinLbl,day2MaxLbl,day3DescLbl,
            day3MinLbl,day3MaxLbl,day4DescLbl,day4MinLbl,day4MaxLbl,day5DescLbl,
            day5MinLbl,day5MaxLbl;

-(void)initialize
{
    queue = [[NSOperationQueue alloc] init];
    shared = self;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    latestWoeId = nil;
    
    
    dayCodesImagesMapping = [NSDictionary dictionaryWithObjectsAndKeys:
                             @"1",@"113",  @"3",@"116", @"9",@"119", @"18",@"122", @"10",@"143", @"7",@"176",
                             @"23",@"179", @"23",@"182", @"30",@"185", @"31",@"200", @"15",@"227", @"25",@"230",
                             @"18",@"248", @"18",@"260", @"7",@"263", @"10",@"266", @"24",@"281", @"24",@"284",
                             @"7",@"293", @"7",@"296", @"7",@"299", @"7",@"302", @"7",@"305", @"7",@"308",
                             @"22",@"311", @"22",@"314", @"24",@"317", @"24",@"320", @"15",@"323", @"15",@"326",
                             @"22",@"329", @"22",@"332", @"22",@"335", @"22",@"338", @"16",@"350", @"7",@"353",
                             @"7",@"356", @"7",@"359", @"15",@"362", @"15",@"365", @"24",@"368", @"24",@"371",
                             @"16",@"374", @"16",@"377", @"12",@"386", @"12",@"389", @"12",@"392", @"12",@"395", nil];
    
    nightCodesImagesMapping = [NSDictionary dictionaryWithObjectsAndKeys:
                               @"28",@"113", @"27",@"116", @"27",@"119", @"18",@"122", @"10",@"143", @"33",@"176",
                               @"23",@"179", @"23",@"182", @"30",@"185", @"31",@"200", @"15",@"227", @"25",@"230",
                               @"18",@"248", @"18",@"260", @"33",@"263", @"10",@"266", @"24",@"281", @"24",@"284",
                               @"33",@"293", @"33",@"296", @"33",@"299", @"33",@"302", @"6",@"305", @"6",@"308",
                               @"22",@"311", @"22",@"314", @"24",@"317", @"24",@"320", @"15",@"323", @"15",@"326",
                               @"22",@"329", @"22",@"332", @"22",@"335", @"22",@"338", @"16",@"350", @"33",@"353",
                               @"6",@"356", @"6",@"359", @"15",@"362", @"15",@"365", @"24",@"368", @"24",@"371",
                               @"16",@"374", @"16",@"377", @"12",@"386", @"12",@"389", @"12",@"392", @"12",@"395", nil];

    isoCodeArr = [NSArray arrayWithObjects:@"IL",@"EG",@"SA",@"SY",@"DZ",@"BH",@"IQ",@"JO",@"KW",@"LB",@"LY",@"MA",@"PS",@"QA",@"SD",@"TN",@"AE",@"YE",@"OM",nil];
}

//to start detecting user location
-(void)startLocationManager
{
    if(!isOnline)
    {
        if ([[iosVersion objectAtIndex:0] intValue] >= 8)
        {
            // Alert style
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"لا يوجد اتصال بالانترنت"  message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث"preferredStyle:UIAlertControllerStyleAlert];
            
            
            UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            }];
            
            // Add actions to the controller so they will appear
            [alert addAction:doNothingAction];
            
            // Finally present the action
            [self presentViewController:alert animated:YES completion:nil];
        }
        else
        {
            UIAlertView *myAlert = [[UIAlertView alloc]
                                initWithTitle:@"لا يوجد اتصال بالانترنت"  message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث"
                                delegate:self
                                cancelButtonTitle:@"متابعة"
                                otherButtonTitles:nil];
            [ myAlert show];
        }
        return;
    }

    if ([CLLocationManager locationServicesEnabled])
    {
        currentCity = nil;
        currentTemperature = nil;
        locationManager = [[CLLocationManager alloc] init];
        locationManager.delegate=self;
        locationManager.desiredAccuracy=kCLLocationAccuracyThreeKilometers;
        [locationManager setDistanceFilter:1500];
        [locationManager setPurpose:@"التطبيق سيتخدم موقعك لتحديد درجة الحرارة"];
        [self showProgressHud];
        
        
        // New method for iOS8
        if ([locationManager respondsToSelector:@selector(requestAlwaysAuthorization)]) {
            [locationManager requestAlwaysAuthorization];
        }
        
        [locationManager startUpdatingLocation];
        [self performSelector:@selector(stopUpdatingLocation:) withObject:@"TimedOut" afterDelay:30];

    }
    else{
        
        if ([[iosVersion objectAtIndex:0] intValue] >= 8)
        {
            // Alert style
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"تحديد المواقع غير نشطة"  message:@"من فضلك نشط خدمة تحديد المواقع لتحديد مدينتك او يمكنك استخدام البحث مباشرة"preferredStyle:UIAlertControllerStyleAlert];
            
            
            UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            }];
            
            // Add actions to the controller so they will appear
            [alert addAction:doNothingAction];
            
            // Finally present the action
            [self presentViewController:alert animated:YES completion:nil];
        }
        else
        {
        
        UIAlertView *myAlert = [[UIAlertView alloc]
                                initWithTitle:@"تحديد المواقع غير نشطة"  message:@"من فضلك نشط خدمة تحديد المواقع لتحديد مدينتك او يمكنك استخدام البحث مباشرة"
                                delegate:self
                                cancelButtonTitle:@"متابعة"
                                otherButtonTitles:nil];
        [myAlert show];
        }
    }

}
-(void)stopUpdatingLocation: (NSNotification* )note
{
    [locationManager stopUpdatingLocation];
}
//when finish detecting location
-(void)locationManager:(CLLocationManager *)manager didUpdateToLocation:(CLLocation *)newLocation fromLocation:(CLLocation *)oldLocation
{
    lastKnownLocation = newLocation ;
   [locationManager stopUpdatingLocation];

    CLGeocoder * geoCoder = [[CLGeocoder alloc] init];

    [geoCoder reverseGeocodeLocation:newLocation completionHandler:^(NSArray *placemarks, NSError *error) {
        CLPlacemark *placemark = [placemarks objectAtIndex:0];
        
        if([self isArabicCity:placemark.ISOcountryCode])
        {
            
        detectedCountry  = placemark.country;
        
        if(placemark.locality!=nil)
            detectedCity = placemark.locality;
        else
            detectedCity = placemark.administrativeArea;

        countyIsoCode = placemark.ISOcountryCode;
        if([countyIsoCode isEqualToString:@"IL"])
            countyIsoCode = @"PS";
            
        detectedCityData = [NSString stringWithFormat:@"isoCode=%@&lat=%f&lon=%f",placemark.ISOcountryCode,lastKnownLocation.coordinate.latitude,lastKnownLocation.coordinate.longitude
                            ];
        
        [self  loadDetectedCityWeather];
            
            

            NSString *locationDetails = [NSString stringWithFormat: @"%@-%@",detectedCountry,detectedCity];
            
           // [userDefs removeObjectForKey:locationDetails];
            
            NSString *savedUserLocation =  [userDefs objectForKey:locationDetails];
            
            
            if(savedUserLocation==nil || [savedUserLocation isEqualToString:locationDetails]==NO)
            {
                [self displayAlert:[NSString stringWithFormat: @"هل ترغب في اضافة موقعك الحالي (%@-%@) للمفضلة ؟",detectedCity,detectedCountry]];
            }
        }
        else
        {
            if ([[iosVersion objectAtIndex:0] intValue] >= 8)
            {
                // Alert style
                UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"لا توجد بيانات متاحة"   message:@"عذرا، لا توجد معلومات متاحة لمدينتك، يمكنك البحث عن مدينة اخري" preferredStyle:UIAlertControllerStyleAlert];
                
                
                UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
                }];
                
                // Add actions to the controller so they will appear
                [alert addAction:doNothingAction];
                
                // Finally present the action
                [self presentViewController:alert animated:YES completion:nil];
            }
            else
            {
            UIAlertView *myAlert = [[UIAlertView alloc]
                                    initWithTitle:@"لا توجد بيانات متاحة"  message:@"عذرا، لا توجد معلومات متاحة لمدينتك، يمكنك البحث عن مدينة اخري"
                                    delegate:self
                                    cancelButtonTitle:@"متابعة"
                                    otherButtonTitles:nil];
            
            
            [myAlert show];
            }
            [self stopProgressHud];
        }
        return;
       // NSLog(@"country code : %@",placemark.ISOcountryCode);
        
    }];

}

-(void)displayAlert:(NSString*)alertMsg{
    if ([[iosVersion objectAtIndex:0] intValue] < 8) {
        UIAlertView *alert = [[UIAlertView alloc] init];
        [alert setTitle:@"تاكيد"];
        [alert setMessage:alertMsg];
        [alert setDelegate:self];
        [alert addButtonWithTitle:@"لا"];
        [alert addButtonWithTitle:@"نعم"];
        [alert show];

    }
    else{
        
        // Alert style
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"تاكيد" message:alertMsg preferredStyle:UIAlertControllerStyleAlert];
        
        UIAlertAction *doAction = [UIAlertAction actionWithTitle:@"نعم" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            [self saveDetectedLocation];
        }];
        
        
        UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"لا" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        }];
        
        // Add actions to the controller so they will appear
        [alert addAction:doNothingAction];
        [alert addAction:doAction];
        
        // Finally present the action
        [self presentViewController:alert animated:YES completion:nil];

    }
}
-(void)saveDetectedLocation
{
    NSString *locationDetails = [NSString stringWithFormat: @"%@-%@",detectedCountry,detectedCity];
    [userDefs setObject:locationDetails forKey:locationDetails];
    City* city = (City*)[[DBManager sharedDBManager] createCity];
    city.countryName = detectedCountry;
    city.name = detectedCity;
    city.weoid = countyIsoCode;
    city.latitude = [NSNumber numberWithFloat: lastKnownLocation.coordinate.latitude];
    city.longitude = [NSNumber numberWithFloat: lastKnownLocation.coordinate.longitude];
    
    [[DBManager sharedDBManager] saveCity:city];
    [[DBManager sharedDBManager] addCityToPreferences:city];
    
}

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
	if (buttonIndex == 1)
	{
        [self saveDetectedLocation];
    }
}



//if location detetcion failed
- (void)locationManager:(CLLocationManager *)manager
       didFailWithError:(NSError *)error
{
    if ([[iosVersion objectAtIndex:0] intValue] >= 8)
    {
        // Alert style
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"خطأ في تحديد الموقع"  message:@"لقد تعذر تحديد موقعك. يمكنك استخدام خاصية البحث" preferredStyle:UIAlertControllerStyleAlert];
   
        
        UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        }];
    
        // Add actions to the controller so they will appear
        [alert addAction:doNothingAction];
    
        // Finally present the action
        [self presentViewController:alert animated:YES completion:nil];
    }
    else
    {
        UIAlertView *myAlert = [[UIAlertView alloc]
                            initWithTitle:@"خطأ في تحديد الموقع"  message:@"لقد تعذر تحديد موقعك. يمكنك استخدام خاصية البحث"
                            delegate:self
                            cancelButtonTitle:@"متابعة"
                            otherButtonTitles:nil];
    
        [myAlert show];
        
    }
    
    [self stopProgressHud];

    lastKnownLocation = nil;
}
//requesting user city Id by the latested detected city
-(NSString*)getCityWeatherId:(double) lat longitude:(double)lon
{
    NSString *cityWeid;
    
    CXMLDocument *parser = [[CXMLDocument alloc] initWithContentsOfURL:[NSURL URLWithString:[NSString stringWithFormat:@"http://where.yahooapis.com/geocode?q=%f,%f&gflags=R&q=10&appid=dze1a538", lat,lon]] options:0 error:nil];
    
 
    
    NSArray *woeidArray = [parser nodesForXPath:@"/ResultSet/Result/woeid" error:nil];
    
    
    if(woeidArray ==nil ||[woeidArray count]<=0)
    {
        return nil;
    }
    else
        cityWeid = [NSString stringWithFormat:@"%@", [[woeidArray objectAtIndex:0] stringValue]];
    
    return cityWeid;

}
#pragma mark -
#pragma mark Fetch loans from internet
-(void)loadCityWeatherData:(City*)city
{
    currentCity = city;
    [self showProgressHud];
    
    if([city.weoid rangeOfCharacterFromSet:[[NSCharacterSet decimalDigitCharacterSet] invertedSet]].location == NSNotFound)
    {
        latestWoeId = city.weoid;
        [self loadWeatherData:city.weoid];
    }
    else
    {
        latestWoeId = nil;
        detectedCountry  = city.countryName;
        detectedCity = city.name;
        
        NSString *countyIsoCode = city.weoid;
        
        detectedCityData = [NSString stringWithFormat:@"isoCode=%@&lat=%f&lon=%f",countyIsoCode,[city.latitude floatValue],[city.longitude floatValue]
                            ];
        
        [self  loadDetectedCityWeather];
    }
}

-(void)loadWeatherData:(NSString*)weoid
{
    currentTemperature =[[DBManager sharedDBManager] getTemperature:currentCity];

    XmlParser *xmlParser = [[XmlParser alloc] init];
    
    xmlParser.temp = currentTemperature;
    xmlParser.targetURL = [    NSURL URLWithString:[NSString stringWithFormat:@"%@%@" ,WEATHER_GRAPPER_PROXY, weoid]];
    
    [self.todayBtn setSelected:YES];
    [self.fiveDaysBtn setSelected:NO];


    [queue addOperation:xmlParser];
    
}


-(void)loadDetectedCityWeather
{
    currentTemperature =[[DBManager sharedDBManager] getTemperature:currentCity];
    
    XmlParser *xmlParser = [[XmlParser alloc] init];
    
    xmlParser.temp = currentTemperature;
    xmlParser.targetURL = [    NSURL URLWithString:
                           [NSString stringWithFormat:@"%@%@" ,WEATHER_GRAPPER_PROXY_ISO_CODE,detectedCityData]];
    
    [self.todayBtn setSelected:YES];
    [self.fiveDaysBtn setSelected:NO];
    
    
    [queue addOperation:xmlParser];

}

- (void)connection:(NSURLConnection *)connection didReceiveResponse:(NSURLResponse *)response {
    [responseData setLength:0];
}

- (void)connection:(NSURLConnection *)connection didReceiveData:(NSData *)data {
    [responseData appendData:data];
}

- (void)connection:(NSURLConnection *)connection didFailWithError:(NSError *)error {
	self.responseData = nil;
}

#pragma mark -
#pragma mark Process loan data


-(void)renderTemperatureData:(Temperature*)temp
{
    currentTemperature = temp;
    
    [self stopProgressHud];

    if(temp==nil)
    {
        if ([[iosVersion objectAtIndex:0] intValue] >= 8)
        {
            // Alert style
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"خطأ"   message:@"عذرا، لقد تعذر الحصول على تحديث لهذه المدينة.يمكنك استخدامك خاصية البحث للبحث عن مدينتك" preferredStyle:UIAlertControllerStyleAlert];
            
            
            UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            }];
            
            // Add actions to the controller so they will appear
            [alert addAction:doNothingAction];
            
            // Finally present the action
            [self presentViewController:alert animated:YES completion:nil];
        }
        else
        {
        
        UIAlertView *myAlert = [[UIAlertView alloc]
                                initWithTitle:@"خطأ"  message:@"عذرا، لقد تعذر الحصول على تحديث لهذه المدينة.يمكنك استخدامك خاصية البحث للبحث عن مدينتك"	delegate:self
								cancelButtonTitle:@"متابعة"
								otherButtonTitles:nil];
        [myAlert show];
        }
    }
    else
    {

    currentTemperature.updateTime =  [self getCurrentLocalDateTime];
    if([self isOfflineSupportEnabled])
        [[DBManager sharedDBManager] saveTemperature:currentTemperature ];

    
    //Today's data
    self.curMaxLbl.text = [currentTemperature.day1.high stringValue];
    self.curMinLbl.text = [currentTemperature.day1.low stringValue];
    
    self.curDescLbl.text =   [self getConditionDesription:currentTemperature.dayNight conditionCode:currentTemperature.code];
                                             //TODO:
    self.curTempLbl.text = [currentTemperature.curTemp stringValue];
    self.windLbl.text = [NSString stringWithFormat:@"%@ كم/س %@",currentTemperature.windSpeed,currentTemperature.windDir];
                         //TODO:currentTemperature.windDir
    self.visiablityLbl.text = [NSString stringWithFormat:@"%@ كم",currentTemperature.visibility];
    self.humdityLbl.text = [NSString stringWithFormat:@"%@ %@",currentTemperature.humidity,@"%"];
    self.pressureLbl.text = [NSString stringWithFormat:@"%@ مللي بار", currentTemperature.pressure];
    self.sunriseLbl.text = currentTemperature.sunRise;
    self.sundownLbl.text = currentTemperature.sunSet;
    self.currentIconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"large%@%@.png",[self getConditionIcon:currentTemperature.code dayIndicator:currentTemperature.dayNight],imagesPostfix]];//TODO:
  
    //Day1 Data

    self.day1DescLbl.text=      [self getConditionDesription:@"d" conditionCode:currentTemperature.day1.code];
    self.day1IconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"small%@%@.png",[self getConditionIcon:currentTemperature.day1.code dayIndicator:nil],imagesPostfix]];//TODO:
    self.day1MaxLbl.text = [currentTemperature.day1.high stringValue];
    self.day1MinLbl.text = [currentTemperature.day1.low stringValue];

    //Day2 Data
    self.day2DescLbl.text =   [self getConditionDesription:@"d" conditionCode:currentTemperature.day2.code];
    self.day2IconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"small%@%@.png",[self getConditionIcon:currentTemperature.day2.code dayIndicator:nil],imagesPostfix]];//TODO:
    self.day2MaxLbl.text = [currentTemperature.day2.high stringValue];
    self.day2MinLbl.text = [currentTemperature.day2.low stringValue];


    //Day3 Data
    self.day3DescLbl.text=   [self getConditionDesription:@"d" conditionCode:currentTemperature.day3.code];
    self.day3IconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"small%@%@.png",[self getConditionIcon:currentTemperature.day3.code dayIndicator:nil],imagesPostfix]];//TODO:
    self.day3MaxLbl.text = [currentTemperature.day3.high stringValue];
    self.day3MinLbl.text = [currentTemperature.day3.low stringValue];
    
    int day3 = [self getWeekDay:currentTemperature.day3.day];
    
    self.day3Img.image = [UIImage imageNamed: [NSString stringWithFormat:@"%d%@.png",day3,imagesPostfix]];
    
    //Day4 Data
    self.day4DescLbl.text=   [self getConditionDesription:@"d" conditionCode:currentTemperature.day4.code];
    self.day4IconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"small%@%@.png",[self getConditionIcon:currentTemperature.day4.code dayIndicator:nil],imagesPostfix]];//TODO:
    self.day4MaxLbl.text = [currentTemperature.day4.high stringValue];
    self.day4MinLbl.text = [currentTemperature.day4.low stringValue];
    
    int day4 = [self getNextDay:day3];
    self.day4Img.image = [UIImage imageNamed: [NSString stringWithFormat:@"%d%@.png",day4,imagesPostfix]];

    //Day5 Data
    self.day5DescLbl.text=   [self getConditionDesription:@"d" conditionCode:currentTemperature.day5.code];
    self.day5IconImg.image = [UIImage imageNamed:[NSString stringWithFormat: @"small%@%@.png",[self getConditionIcon:currentTemperature.day5.code dayIndicator:nil],imagesPostfix]];//TODO:
    self.day5MaxLbl.text = [currentTemperature.day5.high stringValue];
    self.day5MinLbl.text = [currentTemperature.day5.low stringValue];
    
    int day5 =  [self getNextDay:day4];
    self.day5Img.image = [UIImage imageNamed: [NSString stringWithFormat:@"%d%@.png",day5,imagesPostfix]];
        
        if(currentTemperature.city!=nil)
        {
            self.cityLbl.text= currentCity.name;
            self.countryLbl.text = currentCity.countryName;
            
        }
        else
        {
            self.cityLbl.text= detectedCity;
            self.countryLbl.text = detectedCountry;
        }
        NSString *currentTime = [self getCurrentLocalDateTime];
        
        self.currentTimeLbl.text = currentTime;

        
     if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
     {
    
         [self.todayView setHidden:NO];
         [self.forecastView setHidden:YES];
    
         [self.todayBtn setSelected:YES];
         [self.fiveDaysBtn setSelected:NO];
         
         if(currentTemperature.city!=nil)
         {
             self.forecastCityLbl.text= currentCity.name;
             self.forecastCountryLbl.text = currentCity.countryName;
             
         }
         else
         {
             self.forecastCityLbl.text= detectedCity;
             self.forecastCountryLbl.text = detectedCountry;
         }
         self.forecastTimeLbl.text = currentTime;

    }
        
    
    }
}

-(NSString*)getConditionIcon:(NSNumber*)conditionCode dayIndicator:(NSString*)dayCode
{
    NSString *iconId ;
    if(dayCode==nil||[dayCode isEqualToString:@"d"])
       iconId =  [dayCodesImagesMapping objectForKey:[conditionCode stringValue]];
    else
        iconId = [nightCodesImagesMapping objectForKey:[conditionCode stringValue]];
    if(iconId==nil)
        return @"0";
    else
        return iconId;
}

-(NSString*) getConditionDesription:(NSString*)dayNight conditionCode:(NSNumber*)code
{
    NSString *stringKey = [NSString stringWithFormat:@"%@%d",dayNight,[code intValue]];
    return  NSLocalizedString(stringKey,@"");
}

- (IBAction) refreshWeatherBtnPressed:(id)sender
{
    if(!isOnline)
    {
        if ([[iosVersion objectAtIndex:0] intValue] >= 8)
        {
            // Alert style
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"لا يوجد اتصال بالانترنت"    message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث" preferredStyle:UIAlertControllerStyleAlert];
            
            
            UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"متابعة" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            }];
            
            // Add actions to the controller so they will appear
            [alert addAction:doNothingAction];
            
            // Finally present the action
            [self presentViewController:alert animated:YES completion:nil];
        }
        else
        {
        UIAlertView *myAlert = [[UIAlertView alloc]
                                initWithTitle:@"لا يوجد اتصال بالانترنت"  message:@"يجب ان تكون متصلا بالانترنت لكى يتم التحديث"
                                delegate:self
                                cancelButtonTitle:@"متابعة"
                                otherButtonTitles:nil];
        [myAlert show];
        }
        return;
    }
    else if(latestWoeId!=nil)
    {
        [self loadWeatherData:latestWoeId];
    }
    else if(detectedCityData!=nil)
    {
            [self loadDetectedCityWeather];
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
	dateFormatter.dateFormat = @"dd-MMMM";
	[dateFormatter setTimeZone:[NSTimeZone systemTimeZone]];
	
	NSString * formattedDateTime = [NSString stringWithFormat:@"اخر تحديث: %@",[timeFormatter stringFromDate:now]];
    
	return formattedDateTime;
}

-(int) getNextDay:(int)day
{
    day++;
    if(day==7)
        return day;
    else
        return day%7;
}

-(int) getWeekDay:(NSString*)dateString
{

    NSDateFormatter *dateFormat = [[NSDateFormatter alloc] init];
    [dateFormat setDateFormat:@"yyyy-MM-dd"];
    NSDate *date = [dateFormat dateFromString:dateString];
    
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *comps = [gregorian components:NSWeekdayCalendarUnit fromDate:date];
    
    return [comps weekday];
}
-(BOOL)isArabicCity:(NSString*)isoCode
{
    return [isoCodeArr containsObject:isoCode];
}

+ (id)shared;
{
    if (!shared) {
        [[WeatherLocationController alloc] initialize];
    }
    return shared;
}

@end
