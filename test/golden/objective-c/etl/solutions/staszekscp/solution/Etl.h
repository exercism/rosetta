//
//  Etl.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface Etl : NSObject

+ (NSNumber *)transform:( NSDictionary<NSNumber*, NSArray<NSString *>*> *)dict;

@end
