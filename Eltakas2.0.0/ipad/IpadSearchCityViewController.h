//
//  SearchCityViewController.h
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/26/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "IpadTemperatureViewController.h"

@class IpadSearchCityViewController;

@protocol RecentSearchesDelegate
// Sent when the user selects a row in the recent searches list.
- (void)recentSearchesController:(IpadSearchCityViewController *)controller didSelectString:(NSString *)searchString;
@end


@interface IpadSearchCityViewController : UIViewController  <UITableViewDataSource, UITableViewDelegate,NSFetchedResultsControllerDelegate> {
	
	NSFetchedResultsController *fetchedResultsController;
	
	UITableView *tableView;
    
    
    id <RecentSearchesDelegate> delegate;
	
	UIImageView *pageBackgroundView;
    
    NSString *searchKeyWord;
    
    City *latestSelectedCity;
    
}

@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;

@property (retain) id <RecentSearchesDelegate> delegate;

@property(nonatomic,retain) IBOutlet UITableView *tableView;
@property (nonatomic, retain) IBOutlet	UIImageView *pageBackgroundView;

- (void)filterResultsUsingString:(NSString *)filterString ;

@end
