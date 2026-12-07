//
//  Series.h
//  practice
//
//  Created by XiaoxiangWu on 2022/10/19.
//

#ifndef Series_h
#define Series_h


#endif /* Series_h */

@interface Series : NSObject

@property NSString* digits;

-(instancetype) initWithNumberString:(NSString*) input;
-(NSArray*) slicesWithSize:(NSInteger)size;

@end
