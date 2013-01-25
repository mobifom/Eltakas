//
//  CategoryListController.m
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "IpadSearchCityController.h"
#import "City.h"
#import "AppDelegate.h"

@implementation IpadSearchCityController

@synthesize tableView,fetchedResultsController,delegate;


//Searchbar 
- (void)filterResultsUsingString:(NSString *)filterString {
    if([filterString length] >0) {
        NSPredicate *predicate=[NSPredicate predicateWithFormat:@"name BEGINSWITH %@", filterString];
        //NSLog(@"Predicate   =  %@  ",Tosearch);
        [NSFetchedResultsController deleteCacheWithName:@"CityList"]; 
        
        searchKeyWord = filterString;
        
        [fetchedResultsController.fetchRequest setPredicate:predicate];
    }
    else 
    {
        [NSFetchedResultsController deleteCacheWithName:@"CityList"];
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



-(void)searchDisplayController:(UISearchDisplayController *)controller didShowSearchResultsTableView:(UITableView *)tableView {
	
    tableView.frame = self.tableView.frame;
	tableView.backgroundColor =  self.tableView.backgroundColor;
	tableView.alpha=self.tableView.alpha;
    
    //	tableView.backgroundView = pageBackgroundView;
	self.tableView.hidden=YES;
    
}


- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar
{	
    
    self.tableView.hidden=NO;
    [searchBar resignFirstResponder];

}



- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
    if (self) {
        // Custom initialization
    }
    return self;
}



- (void)didReceiveMemoryWarning
{
    // Releases the view if it doesn't have a superview.
    [super didReceiveMemoryWarning];
    
    // Release any cached data, images, etc that aren't in use.
}

#pragma mark - View lifecycle

- (void)viewDidLoad
{
    [super viewDidLoad];
        
    self.contentSizeForViewInPopover = CGSizeMake(300.0, 330.0);

    [[self navigationController] setNavigationBarHidden:YES];

       //self.categoryTitle.textColor = [UIColor colorWithRed:1 green:0.898 blue:0 alpha:1];
       
    [self initAdwrilAdsView];
    
   
    // Do any additional setup after loading the view from its nib.
}


#pragma mark -
#pragma mark Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    // Return the number of sections.
    return [[fetchedResultsController sections] count];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    // Return the number of rows in the section.
    id <NSFetchedResultsSectionInfo> sectionInfo = [[fetchedResultsController sections] objectAtIndex:section];
	
    return [sectionInfo numberOfObjects];
}


// Customize the appearance of table view cells.
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    static NSString *CellIdentifier = @"Cell";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (cell == nil) {
		cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:CellIdentifier];
		cell.opaque = NO;        
    }
    
    [self configureCell:cell atIndexPath:indexPath];
    
    return cell;
}



- (IBAction)backActionPressed:(id)sender
{
    [self.navigationController popViewControllerAnimated:YES];
}



- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    return YES;
}


- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
	
    if (editingStyle == UITableViewCellEditingStyleDelete) {
		
        // Delete the managed object.
		NSManagedObjectContext *context = [fetchedResultsController managedObjectContext];
		[context deleteObject:[fetchedResultsController objectAtIndexPath:indexPath]];
		
        NSError *error;
		
        if (![context save:&error]) {
			
            // Update to handle the error appropriately.
			
            NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
			
            exit(-1);  // Fail
			
        }
		
    }   
	
}



#pragma mark -
#pragma mark Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
	
    if (isOnline==NO ) {
		UIAlertView *myAlert = [[UIAlertView alloc]
								initWithTitle:@"لا يوجد اتصال بالانترنت"   message:@"يجب ان تكون متصلا بالانترنت لكى يعمل البرنامج"
								delegate:self
								cancelButtonTitle:@"متابعة"
								otherButtonTitles:nil];
		[myAlert show];
		return;
	}

    City *city = (City*)[fetchedResultsController objectAtIndexPath:indexPath];	
	//  [self showRecipe:recipe animated:YES];
    
    [[self getApplicationDelegate].ipadDetailViewController reloadMapView:city];

        
}

- (NSFetchedResultsController *)fetchedResultsController {
    
    NSManagedObjectContext *managedObjectContext = [self getApplicationDelegate].managedObjectContext;

    
    if (fetchedResultsController == nil) {
	    // Create the fetch request for the entity.
		
		NSPredicate *predicate=[NSPredicate predicateWithFormat:@"name BEGINSWITH %@", searchKeyWord];
		
	    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
        
		[fetchRequest setPredicate:predicate];	
		
	    // Edit the entity name as appropriate.
	    NSEntityDescription *entity = [NSEntityDescription entityForName:@"City" inManagedObjectContext:managedObjectContext];
	    [fetchRequest setEntity:entity];
		[fetchRequest setFetchBatchSize:20];
	    // Edit the sort key as appropriate.
	    NSSortDescriptor *sortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"name" ascending:YES];

	    NSArray *sortDescriptors = [[NSArray alloc] initWithObjects:sortDescriptor, nil];
	    [fetchRequest setSortDescriptors:sortDescriptors];
	    // Edit the section name key path and cache name if appropriate.
	    // nil for section name key path means "no sections".
	    NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:managedObjectContext sectionNameKeyPath:nil cacheName:@"CityList"];
	    aFetchedResultsController.delegate = self;
	    self.fetchedResultsController = aFetchedResultsController;
		
    }
    
    return fetchedResultsController;
    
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

- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath: (NSIndexPath *)indexPath
{
	return UITableViewCellEditingStyleDelete;
}

- (void)configureCell:(UITableViewCell *)cell atIndexPath:(NSIndexPath *)indexPath 
{
	City *managedObject = (City*)[self.fetchedResultsController objectAtIndexPath:indexPath];
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)
    {
        cell.textLabel.text =  [NSString stringWithFormat:@" %@ - %@",managedObject.name,managedObject.country.name];
        cell.textLabel.font =  [cell.textLabel.font fontWithSize:20];
    }
    else
    {
        cell.textLabel.text =  [NSString stringWithFormat:@"   %@ - %@",managedObject.name,managedObject.country.name];
        cell.textLabel.font =  [cell.textLabel.font fontWithSize:18];
    }
	
    
	cell.textLabel.backgroundColor = [UIColor clearColor];
	cell.textLabel.textAlignment=UITextAlignmentRight;
	
	NSInteger row = [indexPath row];
	
	cell.textLabel.textColor = [UIColor blackColor];
	
	if (row %2 == 0 )
	{
		cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"tab1.png"]];
	}
	else 
	{
		cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"tab2.png"]];
	}
	
	
    //	NSLog(@"%@",cell.textLabel.text);
    
}


- (void)controllerWillChangeContent:(NSFetchedResultsController *)controller {
	
    // The fetch controller is about to start sending change notifications, so prepare the table view for updates.
    [self.tableView beginUpdates];	
}



- (UIViewController *)viewControllerForPresentingModalView {
	
	return self ;	
}



- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
    // e.g. self.myOutlet = nil;
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    // Return YES for supported orientations
    return (interfaceOrientation == UIInterfaceOrientationPortrait);
}

@end
