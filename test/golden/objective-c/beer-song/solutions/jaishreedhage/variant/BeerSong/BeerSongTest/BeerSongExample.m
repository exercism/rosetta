//
//  BeerSongExample.m
//  BeerSong
//
//  Created by Jaishree Dhage on 10/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "BeerSongExample.h"

@interface BeerSongExample ()

@property(nonatomic,readwrite) NSUInteger bottles;

@end

@implementation BeerSongExample

-(instancetype)initWithNumberOfBeerBottles:(NSUInteger)number{
    self = [super init];
    if(self){
        self.bottles = number;
    }
    return self;
}

-(NSString *) song : (NSUInteger) bottle{
    
    NSString *s;
    if(bottle != 0){
        s = @"No more bottles of beer on the wall, no more bottles of beer.\nGo to the store and buy some more, 99 bottles of beer on the wall.";
        return s;
    }
    else if(bottle==1)
        s = [NSString stringWithFormat:@"%lu %@ %lu %@", bottle,@"bottle of beer on the wall,", bottle, @"bottle of beer.\nTake one down and pass it around, no more bottles of beer on the wall.\n\n"];
    else if(bottle==2)
        s = [NSString stringWithFormat:@"%lu %@ %lu %@",bottle,@"bottles of beer on the wall,", bottle, @"bottles of beer.\nTake one down and pass it around, 1 bottle of beer on the wall.\n\n"];
    else
        s = [NSString stringWithFormat:@"%lu %@ %lu %@ %lu %@",bottle,@"bottles of beer on the wall,", bottle, @"bottles of beer.\nTake one down and pass it around,", bottle-1, @"bottles of beer on the wall.\n\n"];
    
    return [s stringByAppendingString:[self song:(bottle-1)]];
}

-(NSString *)singBeerSong{
    
    return [self song:self.bottles];
}

@end