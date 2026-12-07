//
//  NumberClassifier.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef enum {
    NumberClassificationPerfect,
    NumberClassificationDeficient,
    NumberClassificationAbundant
} NumberClassification;

@interface NumberClassifier : NSObject

@property NSNumber* number;

- (id)initWithNumber:(int)number;
- (NumberClassification)classification;

@end
