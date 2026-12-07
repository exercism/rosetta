//
//  Hamming.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef NSMutableDictionary<NSNumber *, NSMutableArray<NSString *>*> Grades;

@interface Hamming : NSObject

+ (int)compute:(NSString*)compute against:(NSString*)against;

@end
