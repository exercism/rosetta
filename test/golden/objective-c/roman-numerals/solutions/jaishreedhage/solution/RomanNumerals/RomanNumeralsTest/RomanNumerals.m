//
//  RomanNumerals.m
//  RomanNumerals
//
//  Created by Jaishree Dhage on 12/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "RomanNumerals.h"

@implementation RomanNumerals

+(NSString *) romanNumeralsForValue:(NSUInteger)value{
    
    NSMutableString *romanString = [NSMutableString string];
    NSInteger times;
    if(value>=1000){
        times = value/1000;
        while(times>0){
            [romanString appendString:@"M"];
            times--;
        }
        value%=1000;
    }
    if(value>=900){
        times = value/900;
        while(times>0){
            [romanString appendString:@"CM"];
            times--;
        }
        value%=900;
    }
    if(value>=500){
        times = value/500;
        while(times>0){
            [romanString appendString:@"D"];
            times--;
        }
        value%=500;
    }
    if(value>=400){
        times = value/400;
        while(times>0){
            [romanString appendString:@"CD"];
            times--;
        }
        value%=400;
    }
    if(value>=100){
        times = value/100;
        while(times>0){
            [romanString appendString:@"C"];
            times--;
        }
        value%=100;
    }
    if(value>=90){
        times = value/90;
        while(times>0){
            [romanString appendString:@"XC"];
            times--;
        }
        value%=90;
    }
    if(value>=50){
        times = value/50;
        while(times>0){
            [romanString appendString:@"L"];
            times--;
        }
        value%=50;
    }
    if(value>=40){
        times = value/40;
        while(times>0){
            [romanString appendString:@"XL"];
            times--;
        }
        value%=40;
    }
    if(value>=10){
        times = value/10;
        while(times>0){
            [romanString appendString:@"X"];
            times--;
        }
        value%=10;
    }
    if(value>=9){
        times = value/9;
        while(times>0){
            [romanString appendString:@"IX"];
            times--;
        }
        value%=9;
    }
    if(value>=5){
        times = value/5;
        while(times>0){
            [romanString appendString:@"V"];
            times--;
        }
        value%=5;
    }
    if(value>=4){
        times = value/4;
        while(times>0){
            [romanString appendString:@"IV"];
            times--;
        }
        value%=4;
    }
    if(value>=1){
        times = value;
        while(times>0){
            [romanString appendString:@"I"];
            times--;
        }
    }
    return romanString;
}

@end