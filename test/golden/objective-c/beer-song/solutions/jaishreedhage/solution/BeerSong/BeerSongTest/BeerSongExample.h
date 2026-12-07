//
//  BeerSongExample.h
//  BeerSong
//
//  Created by Jaishree Dhage on 10/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface BeerSongExample : NSObject

@property (nonatomic,readonly) NSUInteger bottles;

-(instancetype)initWithNumberOfBeerBottles:(NSUInteger) number;
-(NSString *) singBeerSong;

@end