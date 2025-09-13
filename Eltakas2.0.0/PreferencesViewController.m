//
//  PreferencesViewController.m
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 9/27/12.
//  Copyright (c) 2012 Mohamed Hamdi. All rights reserved.
//

#import "PreferencesViewController.h"

@implementation  PreferencesViewController 

@synthesize fetchedResultsController;
@synthesize iphoneContainerController;
@synthesize tableView;


#pragma mark -
#pragma mark View lifecycle


- (id)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil
{
    if(IS_IPHONE5)
    {
        self = [super initWithNibName:@"PreferencesViewController_I5" bundle:nibBundleOrNil];
    }
    else
        self = [super initWithNibName:@"PreferencesViewController" bundle:nibBundleOrNil];

    return self;
}



- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initAdsView];
    
    UIBarButtonItem *addButton = [[UIBarButtonItem alloc] initWithTitle:@"تعديل" style:UIBarButtonItemStyleBordered target:self action:@selector(EditTable:)];
//    self.navigationItem.leftBarButtonItem = addButton;
    [self getApplicationDelegate].navigationController.navigationItem.leftBarButtonItem= addButton;

	//init ads
	NSError *error;
   
    self.tableView.tag = tableTagId;
    
    if (![[self fetchedResultsController] performFetch:&error]) {
		
        // Update to handle the error appropriately.
		
        // NSLog(@"Unresolved error %@, %@", error, [error userInfo]);
		
      //  exit(-1);  // Fail
		
    }
}
-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 7) {
        if(IS_IPHONE5)
        {
            self.view.frame = CGRectMake(0,0,320,500);
        }
        else
        {
           self.view.frame = CGRectMake(0,0,320,412);
        }
        
    }

    
    if(isOnline||[self isOfflineSupportEnabled])
        [self.tableView reloadData];
}


- (IBAction) EditTable:(id)sender{
	if(self.editing)
	{
		[super setEditing:NO animated:NO];
		[self.tableView setEditing:NO animated:NO];
		[self.tableView reloadData];
		[self.navigationItem.leftBarButtonItem setTitle:@"تعديل"];
		[self.navigationItem.leftBarButtonItem setStyle:UIBarButtonItemStylePlain];
	}
	else
	{
		[super setEditing:YES animated:YES];
		[self.tableView setEditing:YES animated:YES];
		[self.tableView reloadData];
		[self.navigationItem.leftBarButtonItem setTitle:@"تم"];
		[self.navigationItem.leftBarButtonItem setStyle:UIBarButtonItemStyleDone];
	}
}

/*
 - (void)viewWillAppear:(BOOL)animated {
 [super viewWillAppear:animated];
 }
 */
/*
 - (void)viewDidAppear:(BOOL)animated {
 [super viewDidAppear:animated];
 }
 */
/*
 - (void)viewWillDisappear:(BOOL)animated {
 [super viewWillDisappear:animated];
 }
 */
/*
 - (void)viewDidDisappear:(BOOL)animated {
 [super viewDidDisappear:animated];
 }
 */
/*
 // Override to allow orientations other than the default portrait orientation.
 - (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation {
 // Return YES for supported orientations.
 return (interfaceOrientation == UIInterfaceOrientationPortrait);
 }
 */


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

- (NSString *)tableView:(UITableView *)tableView titleForDeleteConfirmationButtonForRowAtIndexPath:(NSIndexPath *)indexPath {
    return @"حذف";
}


/*
 // Override to support conditional editing of the table view.
 - (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath {
 // Return NO if you do not want the specified item to be editable.
 return YES;
 }
 */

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



/*
 // Override to support editing the table view.
 - (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath {
 
 if (editingStyle == UITableViewCellEditingStyleDelete) {
 // Delete the row from the data source.
 [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
 }
 else if (editingStyle == UITableViewCellEditingStyleInsert) {
 // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view.
 }
 }
 */



/*
 // Override to support rearranging the table view.
 - (void)tableView:(UITableView *)tableView moveRowAtIndexPath:(NSIndexPath *)fromIndexPath toIndexPath:(NSIndexPath *)toIndexPath {
 }
 */


/*
 // Override to support conditional rearranging of the table view.
 - (BOOL)tableView:(UITableView *)tableView canMoveRowAtIndexPath:(NSIndexPath *)indexPath {
 // Return NO if you do not want the item to be re-orderable.
 return YES;
 }
 */


#pragma mark -
#pragma mark Table view delegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
	Preferences *preferences = (Preferences*)[fetchedResultsController objectAtIndexPath:indexPath];
    
    preferences.city.temperature = preferences.temperature;

    [iphoneContainerController loadCityTemperature:preferences.city];
    
	//  [self showRecipe:recipe animated:YES];
	
	//[eltakasAppDelegate displayCityTemperature:preferences.city preferences:NO];
	
    // Navigation logic may go here. Create and push another view controller.
    /*
     <#DetailViewController#> *detailViewController = [[<#DetailViewController#> alloc] initWithNibName:@"<#Nib name#>" bundle:nil];
     // ...
     // Pass the selected object to the new view controller.
     [self.navigationController pushViewController:detailViewController animated:YES];
     [detailViewController release];
     */
}


/**
 
 Returns the fetched results controller. Creates and configures the controller if necessary.
 
 */

- (NSFetchedResultsController *)fetchedResultsController {
	
    if (fetchedResultsController != nil) {
	    return fetchedResultsController;
	}
	
	self.fetchedResultsController = [[DBManager sharedDBManager] preparePreferencesFetchedResultsController];
    fetchedResultsController.delegate = self;

//    self.tableView.editing = YES;
	
    // Memory management.
	
    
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
//    if([indexPath row]==1 &&[super isCurrentLocationInFavourite])
  //  {
            //
    //}
//    else
    {
	NSManagedObject *managedObject = [self.fetchedResultsController objectAtIndexPath:indexPath];
	
	City *city = (City*)[managedObject valueForKey:@"city"] ;
    Temperature *temperature  = (Temperature*)[managedObject valueForKey:@"temperature"] ;

    
    if(temperature!=nil&&	[self isOfflineSupportEnabled]==YES)
	{
		cell.textLabel.text = [NSString stringWithFormat:@"%@ - %@ \t %i -%i", city.name, city.countryName,[temperature.day1.high intValue],[temperature.day1.low intValue]];
	}
	else {
		cell.textLabel.text = [NSString stringWithFormat:@"%@ - %@", city.name, city.countryName];
	}
    
	
	cell.textLabel.backgroundColor = [UIColor clearColor];
	cell.textLabel.textAlignment=UITextAlignmentRight;
	
	NSInteger row = [indexPath row];
	
	cell.textLabel.textColor = [UIColor whiteColor];
	
	if (row %2 == 0 )
	{
		cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"even.png"]];
	}
	else
	{
		cell.backgroundView =  [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"odd.png"]];
	}
	
	}
    //	NSLog(@"%@",cell.textLabel.text);
    
}

@end