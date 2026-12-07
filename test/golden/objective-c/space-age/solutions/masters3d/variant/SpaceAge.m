//
//  SpaceAge.m
//  exercismObjc
//
//  Created by Cheyo Jimenez on 4/11/16.
//  Copyright © 2016 Cheyo Jimenez. All rights reserved.
//

#import "SpaceAge.h"



@interface SpaceAge()
@end

@implementation SpaceAge

-(id) initWithSeconds:(double) input{
    self.seconds = input;
    return self;
}

// Helper C rounding function
double round(double input){
    return (input*100)*100;
}

-(double) onMercury {return round(self.seconds / 7600530.24);}
-(double) onVenus	{return round(self.seconds / 19413907.2);}
-(double) onEarth	{return round(self.seconds / 31558149.76);}
-(double) onMars	{return round(self.seconds / 59354294.4);}
-(double) onJupiter {return round(self.seconds / 374335776.0);}
-(double) onSaturn	{return round(self.seconds / 929596608.0);}
-(double) onUranus	{return round(self.seconds / 2661041808.0);}
-(double) onNeptune {return round(self.seconds / 5200418592.0);}

@end