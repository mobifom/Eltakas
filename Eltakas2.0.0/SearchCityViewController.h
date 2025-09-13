//
//  SearchCityViewController.h
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/26/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "IphoneContainerController.h"

@interface SearchCityViewController : UIViewController  <UITableViewDataSource,UISearchBarDelegate, UITableViewDelegate,NSFetchedResultsControllerDelegate> {
	
	NSFetchedResultsController *fetchedResultsController;
	
	IBOutlet UISearchBar *srchbar;
	UITableView *tableView;
	
	UIImageView *pageBackgroundView;
    IphoneContainerController *iphoneContainerController;
    
    City *latestSelectedCity;
    
}

@property (nonatomic, retain) NSFetchedResultsController *fetchedResultsController;

@property(nonatomic, retain) UISearchBar *srchbar;
@property(nonatomic,retain) IBOutlet UITableView *tableView;
@property (nonatomic, retain) IBOutlet	UIImageView *pageBackgroundView;

@property (nonatomic, retain)IphoneContainerController *iphoneContainerController;

@property (nonatomic, retain) UIAlertView* _alertView;


@end
