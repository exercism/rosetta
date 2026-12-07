#import <Foundation/Foundation.h>

@interface NSArray (Strain)

- (NSArray *)discard:(BOOL (^)(id  _Nonnull arrayElement))iteratorBlock;
- (NSArray *)keep:(BOOL)shouldKeep where:(BOOL (^)(id  _Nonnull arrayElement))iteratorBlock;

@end