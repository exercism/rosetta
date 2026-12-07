//
//  RunLengthEncoding.h
//  RunLengthEncoding
//
//  Created by Jaishree Dhage on 12/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RunLengthEncoding : NSObject

+(NSString *)encode : (NSString *)string;
+(NSString *)decode : (NSString *)string;

@end