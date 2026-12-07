//
//  PascalsTriangle.h
//  PascalsTriangle
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface PascalsTriangle : NSObject

@property (nonatomic,strong,readonly) NSArray * rows;
@property (nonatomic,readonly) NSInteger numberOfRows;

-(instancetype)initWithNumberOfRows:(NSUInteger) rows;

@end