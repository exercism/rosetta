//
//  LargestSeriesProduct.h
//  LargestSeriesProduct
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LargestSeriesProduct : NSObject

@property(nonatomic,strong,readonly) NSString *string;

-(instancetype) initWithNumberString:(NSString *)string;

-(NSInteger) largestProduct:(NSInteger) value;

@end