//
//  PreferencesViewController.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 9/27/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "IphoneContainerController.h"


@interface PreferencesViewController : UIViewController <UITableViewDataSource, UITableViewDelegate,NSFetchedResultsControllerDelegate> {
    
	NSFetchedResultsController *fetchedResultsController;
	UITableView *tableView;
    IphoneContainerController *iphoneContainerController;

}


@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;
@property (nonatomic, retain)IphoneContainerController *iphoneContainerController;


@property(nonatomic,retain) IBOutlet UITableView *tableView;


@end