//
//  BinarySearch.h
//  BinarySearch
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface BinarySearch : NSObject

@property(nonatomic,strong,readonly) NSArray<NSNumber *> * list;
-(instancetype) initWithArray:(NSArray<NSNumber *> *) array;
-(NSInteger) searchFor:(NSInteger)number;
-(NSInteger) middle;

@end