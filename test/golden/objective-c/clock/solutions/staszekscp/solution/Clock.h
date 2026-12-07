//
//  Clock.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface Clock : NSObject

@property (nonatomic, assign) int hours;
@property (nonatomic, assign) int minutes;

+ (void)main;
+ (NSString*)clockWithHours:(int)hour;
- (NSString*)format:(int)hour minutes:(int)minutes;
+ (NSString*)clockWithHours:(int)hour minutes:(int)minutes;
- (id)addMinutes:(int)minutes;
- (id)subtractMinutes:(int)minutes;


@end
