@import Foundation;

@interface Gigasecond : NSObject
@property (nonatomic, readonly, strong) NSDate *gigasecondDate;

- (instancetype)initWithStartDate:(NSDate *)date;

@end
