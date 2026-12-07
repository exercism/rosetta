#import <Foundation/Foundation.h>

@interface BeerSongExample : NSObject

@property int numberOfBottles;

- (id)initWithNumberOfBeerBottles:(int)numberOfBottles;
- (NSString *)singBeerSong;

@end
