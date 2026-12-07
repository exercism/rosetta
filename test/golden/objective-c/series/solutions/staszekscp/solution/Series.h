//
//  Series.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface Series : NSObject

@property NSString *numberString;

- (id)initWithNumberString:(NSString *)numberString;
- (NSArray *)slicesWithSize:(int)sliceSize;

@end
