//
//  SearchCityViewController.m
//  Eltakas2.0.0
//
//  Created by Mohamed Hamdi on 9/26/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "SearchCityViewController.h"


@implementation SearchCityViewController

@synthesize fetchedResultsController;
@synthesize  iphoneContainerController;
@synthesize srchbar,_alertView;
@synthesize tableView,pageBackgroundView;


#pragma mark -
#pragma mark View lifecycle

- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    if(IS_IPHONE5)
    {
        self = [super initWithNibName:@"SearchCityViewController_I5" bundle:nibBundleOrNil];
    }
    else
        self = [super initWithNibName:@"SearchCityViewController" bundle:nibBundleOrNil];
    
    return self;
}


-(void) searchBar:(UISearchBar *) searchBar textDidChange:(NSString *) Tosearch{
    if([[searchBar text] length] >0) {
        NSPredicate *predicate=[NSPredicate predicateWithFormat:@"name BEGINSWITH %@", [searchBar text]];
        //NSLog(@"Predicate   =  %@  ",Tosearch);
        [NSFetchedResultsController deleteCacheWithName:@"RootSearch"];
        
        [fetchedResultsController.fetchRequest setPredicate:predicate];
    }
    else
    {
        [NSFetchedResultsController deleteCacheWithName:@"RootSearch"];
        return;
        //[fetchedResultsController.fetchRequest setPredicate:nil];
        
    }
    NSError *error = nil;

    if (![[self fetchedResultsController] performFetch:&error])
    {
        // Handle error
        NSLog(@"Unresolved error %@, %@", error, [error userInfo]); exit(-1); // Fail
    }
	
    
    [self.tableView reloadData];
	
	return;
}

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    self.tableView.hidden=NO;
    [self.srchbar resignFirstResponder];
    srchbar.text=@"";
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 7) {
        if(IS_IPHONE5)
        {
            self.tableView.frame = CGRectMake(0,95,320,405);
        }
        else
        {
            self.tableView.frame = CGRectMake(0,95,320,317);
        }
        
    }

    [self.tableView reloadData];

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.tag = tableTagId;
    [self initAdsView];
    
}

-(void)searchDisplayController:(UISearchDisplayController *)controller didShowSearchResultsTableView:(UITableView *)tableView {
   /*
    tableView.frame = self.tableView.frame;
	tableView.backgroundColor =  self.tableView.backgroundColor;
	tableView.alpha=self.tableView.alpha;
    

    //	tableView.backgroundView = pageBackgroundView;
	self.tableView.hidden=YES;
    */
    
}

- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar
{
    
    self.tableView.hidden=NO;
    [searchBar resignFirstResponder];
    
}


#pragma mark -
#pragma mark Table view data source
/*
 - (void)viewWillAppear:(BOOL)animated {
 [super viewWillAppear:animated];
 }*/

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    
    return [[fetchedResultsController sections] count];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
	id <NSFetchedResultsSectionInfo> sectionInfo = [[self.fetchedResultsController sections] objectAtIndex:section];
	return [sectionInfo numberOfObjects];
    
}


// Customize the appearance of table view cells.
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [self.tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
		
	//	NSInteger row = [indexPath row];
        
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
		
        	cell.opaque = NO;
	}
    
    // Configure the cell.
    [self configureCell:cell atIndexPath:indexPath];
    
    return cell;
}



/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */



// Override to support editing the table view.
- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
    
}



/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath {
 }
 */



// Override to support conditional rearranging of the table view.
- (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath {
    // Return NO if you do not want the item to be re-orderable.
    return NO;
}



#pragma mark -
#pragma mark Table view delegate

///todo

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
	latestSelectedCity = (City *)[fetchedResultsController objectAtIndexPath:indexPath];
    
    //  [self showRecipe:recipe animated:YES];
     
    if([[DBManager sharedDBManager]isCityInPreferences:latestSelectedCity]==NO)
    {
        [self displayAlert:[NSString stringWithFormat: @"هل ترغب في اضافة مدينة  %@ للمفضلة ؟",latestSelectedCity.name]];
    }
    else
        [iphoneContainerController loadCityTemperature:latestSelectedCity];

}




- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if ([alertView tag] == 701) {
        if (buttonIndex == 1)
        {
            [[DBManager sharedDBManager] addCityToPreferences:latestSelectedCity];
            //      NSLog(@"Add city to preferences %@",latestSelectedCity.weoid);
            
        }
        [iphoneContainerController loadCityTemperature:latestSelectedCity];
    }
	
}
-(void)displayAlert:(NSString*)alertMsg{
 
     if ([[iosVersion objectAtIndex:0] intValue] < 8) {
         
         _alertView = [[UIAlertView alloc] init];
         [_alertView setMessage:alertMsg];
         [_alertView setTitle:@"تاكيد"];
         [_alertView setMessage:[NSString stringWithFormat: @"هل ترغب في اضافة مدينة  %@ للمفضلة ؟",latestSelectedCity.name]];
         [_alertView setDelegate:self];
         [_alertView addButtonWithTitle:@"لا"];
         [_alertView addButtonWithTitle:@"نعم"];
         [_alertView setTag:701];
         [_alertView show];
    }
    else{
        
        // Alert style
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"تاكيد" message:[NSString stringWithFormat: @"هل ترغب في اضافة مدينة  %@ للمفضلة ؟",latestSelectedCity.name] preferredStyle:UIAlertControllerStyleAlert];
      
        UIAlertAction *doAction = [UIAlertAction actionWithTitle:@"نعم" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            [[DBManager sharedDBManager] addCityToPreferences:latestSelectedCity];
            [iphoneContainerController loadCityTemperature:latestSelectedCity];
        }];
        
        
        UIAlertAction *doNothingAction = [UIAlertAction actionWithTitle:@"لا" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            [iphoneContainerController loadCityTemperature:latestSelectedCity];
        }];
        
        // Add actions to the controller so they will appear
        [alert addAction:doNothingAction];
        [alert addAction:doAction];
        
        // Finally present the action
        [self presentViewController:alert animated:YES completion:nil];
    
    }
}

- (void)alertView:(UIAlertView *)alertView didDismissWithButtonIndex:(NSInteger)buttonIndex {
    _alertView.delegate = nil;
    _alertView = nil;
    
}
#pragma mark -

#pragma mark Fetched results controller



- (NSFetchedResultsController *)fetchedResultsController {
    
    // Set up the fetched results controller if needed.
	if (fetchedResultsController == nil) {
	    // Create the fetch request for the entity.
		
		fetchedResultsController = [[DBManager sharedDBManager] prepareSearchFetchedResultsController:srchbar.text];
        
	    fetchedResultsController.delegate = self;
    }
    
    return fetchedResultsController;
}




- (void)controllerWillChangeContent:(NSFetchedResultsController *)controller {
	
    // The fetch controller is about to start sending change notifications, so prepare the table view for updates.
    [self.tableView beginUpdates];
}

- (void)controller:(NSFetchedResultsController *)controller didChangeObject:(id)anObject
       atIndexPath:(NSIndexPath *)indexPath forChangeType:(NSFetchedResultsChangeType)type
      newIndexPath:(NSIndexPath *)newIndexPath {
    
    switch(type) {
            
        case NSFetchedResultsChangeInsert:
            [self.tableView insertRowsAtIndexPaths:[NSArray arrayWithObject:newIndexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeUpdate:
            [self configureCell:[self.tableView cellForRowAtIndexPath:indexPath] atIndexPath:indexPath];
            break;
            
        case NSFetchedResultsChangeMove:
            [self.tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
            [self.tableView insertRowsAtIndexPaths:[NSArray arrayWithObject:newIndexPath]withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controller:(NSFetchedResultsController *)controller didChangeSection:(id <NSFetchedResultsSectionInfo>)sectionInfo
           atIndex:(NSUInteger)sectionIndex forChangeType:(NSFetchedResultsChangeType)type {
    
    switch(type) {
        case NSFetchedResultsChangeInsert:
            [self.tableView insertSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
            
        case NSFetchedResultsChangeDelete:
            [self.tableView deleteSections:[NSIndexSet indexSetWithIndex:sectionIndex] withRowAnimation:UITableViewRowAnimationFade];
            break;
    }
}

- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller {
	
    // The fetch controller has sent all current change notifications, so tell the table view to process all updates.
	//[[[self searchDisplayController] searchResultsTableView] endUpdates];
}

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath
{
    City *managedCityObject = (City*)[self.fetchedResultsController objectAtIndexPath:indexPath];
    cell.textLabel.text = [NSString stringWithFormat:@"%@ - %@", managedCityObject.name,managedCityObject.countryName];
    
    // All bgColor configuration moves here
    cell.textLabel.backgroundColor = [UIColor clearColor];
    cell.textLabel.textAlignment=UITextAlignmentRight;
    
    cell.textLabel.textColor = [UIColor whiteColor];
    
    NSInteger row = [indexPath row];
    
    if (row %2 == 0 )
    {
        cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"even.png"]];
    }
    else
    {
        cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"odd.png"]];
    }
    
}

- (UIViewController *)viewControllerForPresentingModalView {
	
	return self ;
}

- (UITableViewCellEditingStyle)tableView:(UITableView *)aTableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Detemine if it's in editing mode
    if (self.editing)
    {
        return UITableViewCellEditingStyleDelete;
    }
    
    return UITableViewCellEditingStyleNone;
}

-(void) searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
    [searchBar resignFirstResponder];
}

- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar
{
    [srchbar setShowsCancelButton:YES];
}

-(void)searchBarTextDidEndEditing:(UISearchBar *)searchBar
{
    [srchbar setShowsCancelButton:NO];
    [searchBar resignFirstResponder];
    
}


- (UIViewController *)rootViewControllerForAd {
	
	return self ;
}

#pragma mark -
#pragma mark Memory management

- (void)didReceiveMemoryWarning {
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Relinquish ownership any cached data, images, etc. that aren't in use.
}

- (void)viewDidUnload {
	
    // Relinquish ownership of anything that can be recreated in viewDidLoad or on demand.
    // For example: self.myOutlet = nil;
}

@end
