//
//  Luhn.h
//  Luhn
//
//  Created by Jaishree Dhage on 12/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface Luhn : NSObject

@property (nonatomic,readonly) BOOL isValid;

-(instancetype)initWithString:(NSString *)string;

@end