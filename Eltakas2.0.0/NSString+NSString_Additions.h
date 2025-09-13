//
//  NSString+NSString_Additions.h
//  TheNewEltakas
//
//  Created by Mohamed Hamdi on 6/1/13.
//  Copyright (c) 2013 Mohamed Hamdi. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface NSString (NSString_Additions)
- (NSString *) urlEncodeUsingEncoding:(NSStringEncoding)encoding;
- (BOOL) isValidEmail;

@end
