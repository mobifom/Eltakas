//
//  CategoryListController.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "City.h"
#import "Country.h"

@class IpadSearchCityController;

@protocol RecentSearchesDelegate
// Sent when the user selects a row in the recent searches list.
- (void)recentSearchesController:(IpadSearchCityController *)controller didSelectString:(NSString *)searchString;
@end

@interface IpadSearchCityController : UIViewController <UITableViewDataSource, UITableViewDelegate,NSFetchedResultsControllerDelegate>
{
    id <RecentSearchesDelegate> delegate;

    NSFetchedResultsController *fetchedResultsController; 
    
    UITableView *tableView; 
    
    NSString *searchKeyWord;
    
}

@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;

@property (retain) id <RecentSearchesDelegate> delegate;

@property(nonatomic,retain) IBOutlet UITableView *tableView; 

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath ;

- (void)filterResultsUsingString:(NSString *)filterString;


@end