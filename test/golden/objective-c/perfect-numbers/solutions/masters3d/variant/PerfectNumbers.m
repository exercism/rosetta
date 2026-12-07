//
//  PerfectNumbers.m
//  exercismObjc
//
//  Created by Cheyo Jimenez on 4/10/16.
//  Copyright © 2016 Cheyo Jimenez. All rights reserved.
//

#import "PerfectNumbers.h"


@interface NumberClassifier()
+(int)sum:(int)factorsNumber;
@property int number;
@end

@implementation NumberClassifier


+(int)sum:(int)factorsNumber{
    int total  = 0;
    for (int i = 1; i <= factorsNumber; i++) {
        if ((factorsNumber % i) == 0) {
            total = total + i;
        }
    }
    return total;
}

-(id)initWithNumber:(int) input {
    self.number = input;
    return self;
}

-(NumberClassification) classification {
    
    int result = [NumberClassifier sum: self.number];
    
    if ( result == self.number) { return  NumberClassificationPerfect;}
    if ( result >  self.number) { return  NumberClassificationAbundant;}
    if ( result <  self.number) { return  NumberClassificationDeficient;}
    
    return NumberClassificationNone;
    
}

@end