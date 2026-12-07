#import <Foundation/Foundation.h>

@interface Gigasecond : NSObject

@property (nonatomic, strong) NSDate *gigasecondDate;

- (instancetype)initWithStartDate:(NSDate *)startDate;

@end