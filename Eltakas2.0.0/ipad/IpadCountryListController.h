//
//  CategoryListController.h
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
#import"Country.h"

@class IpadDetailViewController;

@interface IpadCountryListController : UIViewController <UITableViewDataSource, UITableViewDelegate,NSFetchedResultsControllerDelegate>
{
 
    NSFetchedResultsController *fetchedResultsController; 
    
    UITableView *tableView; 
    IpadDetailViewController *detailViewController;
    
}

@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;

@property(nonatomic,retain) IBOutlet UITableView *tableView; 

@property(retain) IpadDetailViewController *detailViewController;

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath ;

@end