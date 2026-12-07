#import <Foundation/Foundation.h>

typedef NSArray<NSString*> StringArray;

@interface Etl : NSObject
+ (NSDictionary<NSString*, NSNumber*>*)transform:(NSDictionary<NSNumber*, StringArray*>*)old;
@end
