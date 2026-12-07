#import <Foundation/Foundation.h>

@interface BinarySearch : NSObject

@property NSArray *list;

- (id)initWithArray:(NSArray *)array;
- (NSUInteger)searchFor:(int)number;
- (NSUInteger)middle;

@end
