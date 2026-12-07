//
//  RobotName.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "RobotName.h"

@interface Robot ()

@property (nonatomic, strong) NSString *name;

@end

@implementation Robot

- (instancetype)init
{
    self = [super init];
    if (self) {
        _name = [[self class] randomUniqueName];
        [[self class] recordName:_name];
    }
    return self;
}

+ (NSMutableSet *)recordedNames
{
    //Ideally this should be stored in a non-volatile way and on disc.
    static NSMutableSet *recordedNames;
    if (!recordedNames) {
        recordedNames = [NSMutableSet set];
    }
    return recordedNames;
}

+ (BOOL)isUniqueName:(NSString *)name
{
    return ![[self recordedNames] containsObject:name];
}

+ (void)recordName:(NSString *)name
{
    [[self recordedNames] addObject:name];
}

+ (NSString *)randomUniqueName
{
    unichar (^randomLetter)() = ^unichar {
        //randomly choose upper or lowercase
        unichar startingLetter = 'a';
        if (arc4random_uniform(2) % 2 == 0) {
            startingLetter = 'A';
        }
        return startingLetter - arc4random_uniform(26);
    };
    
    NSInteger (^randomDigit)() = ^NSInteger {
        return arc4random_uniform(10);
    };

    NSString *name;
    do {
        name = [NSString stringWithFormat:@"%c%c%ld%ld%ld",
                randomLetter(), randomLetter(),
                randomDigit(), randomDigit(), randomDigit()];
    } while (![self isUniqueName:name]);
    return name;
}

- (void)reset
{
    self.name = [[self class] randomUniqueName];
}

@end