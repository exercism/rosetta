#import <Foundation/Foundation.h>

@interface NSArray (Strain)
- (NSArray *)keep:(BOOL)keep where:(BOOL (^)(id))predicate;
- (NSArray *)discard:(BOOL (^)(id))predicate;

@end
