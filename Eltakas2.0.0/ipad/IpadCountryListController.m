//
//  CategoryListController.m
//  ContentApplication
//
//  Created by Mohamed Hamdi on 1/1/12.
//  Copyright (c) 2012 Interactive Mobi. All rights reserved.
//

#import "IpadCountryListController.h"
#import "SearchCityController.h"
//#import "DetailViewController.h"
#import "AboutViewController.h"
#import "SCAppUtils.h"



@implementation IpadCountryListController

@synthesize tableView,fetchedResultsController,detailViewController;


- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    self = [super initWithNibName:@"IpadCountryListController" bundle:nibBundleOrNil];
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
    
    NSError *error;
    
    self.contentSizeForViewInPopover = CGSizeMake(320.0, 600.0);
    
    [SCAppUtils customizeNavigationController:self.navigationController];


    
   // [[self navigationController] setNavigationBarHidden:YES];

    
    if (![[self fetchedResultsController] performFetch:&error]) {
		
        // Update to handle the error appropriately.
		
        // NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
		
        exit(-1);  // Fail
		
    }
    
    
   // [self initAdwrilAdsView];

    // Do any additional setup after loading the view from its nib.
}

#pragma mark -
#pragma mark Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    // Return the number of sections.    
    NSInteger count = [[fetchedResultsController sections] count];
    return count;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    // Return the number of rows in the section.
    id <NSFetchedResultsSectionInfo> sectionInfo = [[fetchedResultsController sections] objectAtIndex:section];
    
    NSInteger count = [sectionInfo numberOfObjects];
    return count;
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




- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
    return NO;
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
	    [tableView deselectRowAtIndexPath:indexPath animated:YES];    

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

    [self.detailViewController reloadMapView:city];

}


- (NSFetchedResultsController *)fetchedResultsController {
	
    if (fetchedResultsController != nil) {
	    return fetchedResultsController;
	}
    /*
     Set up the fetched results controller.
     */
    // Create the fetch request for the entity.
    NSFetchRequest *fetchRequest = [[NSFetchRequest alloc] init];
    
    // Edit the entity name as appropriate.
    
    NSEntityDescription *entity = [NSEntityDescription entityForName:@"City" inManagedObjectContext:[self getManagedObjectContext]];
    
    [fetchRequest setEntity:entity];
    
    // Set the batch size to a suitable number.
    
    [fetchRequest setFetchBatchSize:20];
    
    // Sort using the timeStamp property..
    
    NSSortDescriptor *cityNameSortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"name" ascending:YES];
    NSSortDescriptor *countrySortDescriptor = [[NSSortDescriptor alloc] initWithKey:@"country.name" ascending:YES];
    
    NSArray *sortDescriptors = [[NSArray alloc] initWithObjects:countrySortDescriptor,cityNameSortDescriptor, nil];
    
    [fetchRequest setSortDescriptors:sortDescriptors];
    
    // Use the sectionIdentifier property to group into sections.
    
    NSFetchedResultsController *aFetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest managedObjectContext:[self getManagedObjectContext] sectionNameKeyPath:@"country.name"   cacheName:@"CountryRoot"];
    
    aFetchedResultsController.delegate = self;
    
    self.fetchedResultsController = aFetchedResultsController;
    
    return fetchedResultsController;
}    

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    if ([[fetchedResultsController sections] count] > section)
    {
        id <NSFetchedResultsSectionInfo> sectionInfo = [[self.fetchedResultsController sections] objectAtIndex:section];
        
        return [sectionInfo  name];
    }
    return nil;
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
        cell.textLabel.text =  [NSString stringWithFormat:@"   %@",managedObject.name];
        cell.textLabel.font =  [cell.textLabel.font fontWithSize:30];
    }
    else
    {
        cell.textLabel.text =  [NSString stringWithFormat:@"   %@",managedObject.name];
        cell.textLabel.font =  [cell.textLabel.font fontWithSize:18];
    }
    
        if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
  
            cell.textLabel.font =  [cell.textLabel.font fontWithSize:18];
        }
        else	
        {
//            cell.textLabel.text =  [NSString stringWithFormat:@"        %@",managedObject.name];
            cell.textLabel.font =  [cell.textLabel.font fontWithSize:30];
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

-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    UILabel *lbl = [[UILabel alloc] init];
    lbl.textAlignment = UITextAlignmentCenter;
    lbl.font = [UIFont fontWithName:@"Helvetica-Bold" size:18];
    
    if ([[fetchedResultsController sections] count] > section)
    {
        id <NSFetchedResultsSectionInfo> sectionInfo = [[self.fetchedResultsController sections] objectAtIndex:section];
        
        lbl.text =  [sectionInfo name];
    }
    
    lbl.textColor = [UIColor blackColor];
    lbl.shadowColor = [UIColor grayColor];
    lbl.shadowOffset = CGSizeMake(0,1);
//    lbl.backgroundColor = [UIColor colorWithPatternImage:[UIImage imageNamed:@"my_head_bg"]];
    lbl.alpha = 0.9;
    return lbl;
}


//adwril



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
    return YES;
}

@end
