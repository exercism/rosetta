#import "BeerSong.h"

@interface BeerSongExample ()
@property (assign, nonatomic) NSInteger bottles;
@end

@implementation BeerSongExample
- (instancetype)initWithNumberOfBeerBottles:(NSInteger)bottles {
    self = [super init];
    self.bottles = bottles;
    return self;
}
- (NSString*)singBeerSong {
    static NSString* template[] = {
        @"No more bottles of beer on the wall, no more bottles of beer.\n"
        "Go to the store and buy some more, 99 bottles of beer on the wall.",
        @"1 bottle of beer on the wall, 1 bottle of beer.\n"
        "Take one down and pass it around, no more bottles of beer on the wall.",
        @"2 bottles of beer on the wall, 2 bottles of beer.\n"
        "Take one down and pass it around, 1 bottle of beer on the wall.",
        @"%1$ld bottles of beer on the wall, %1$ld bottles of beer.\n"
        "Take one down and pass it around, %2$ld bottles of beer on the wall.",
    };
    NSMutableArray* verses = [NSMutableArray array];
    for (NSInteger i = self.bottles; i >= 0; --i) {
        NSString* verse = [NSString stringWithFormat:template[MIN(3,i)], i, i-1];
        [verses addObject:verse];
    }
    return [verses componentsJoinedByString:@"\n\n"];
}
@end
