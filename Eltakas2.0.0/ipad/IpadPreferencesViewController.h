//
//  PreferencesViewController.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 9/27/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "IpadTemperatureViewController.h"


@interface IpadPreferencesViewController : UIViewController <UITableViewDataSource, UITableViewDelegate,NSFetchedResultsControllerDelegate> {
    
	NSFetchedResultsController *fetchedResultsController;
	UITableView *tableView;
    IpadTemperatureViewController *ipadTemperatureViewController;

}


@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;
@property (nonatomic, retain)IpadTemperatureViewController *ipadTemperatureViewController;


@property(nonatomic,retain) IBOutlet UITableView *tableView;



@end