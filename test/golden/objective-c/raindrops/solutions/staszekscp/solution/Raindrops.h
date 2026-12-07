//
//  Raindrops.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface Raindrops : NSObject

@property NSNumber* number;

- (id)initWithNumber:(int)number;
- (NSString*)sounds;

@end
