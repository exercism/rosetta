//
//  ScrabbleScore.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface ScrabbleScore : NSObject

@property NSString* word;

- (id)initWithWord:(NSString*)word;
- (int)score;
+ (int)score:(NSString*)word;

@end
