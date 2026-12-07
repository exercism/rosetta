#import <Foundation/Foundation.h>

@interface BinarySearch : NSObject
- (instancetype)initWithArray:(NSArray*)array;
@property (strong, nonatomic, readonly) NSArray* list;
- (NSInteger)searchFor:(NSInteger)value;
- (NSInteger)middle;
@end
