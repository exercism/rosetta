//
//  PhoneNumber.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface PhoneNumber : NSObject

@property NSString* phoneNumber;

- (id)initWithString:(NSString*)string;
- (NSString*)number;
- (NSString*)formatNumber;
- (NSString*)areaCode;
- (NSString*)description;

@end
