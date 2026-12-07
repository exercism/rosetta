//
//  Allergies.m
//  Allergies
//
//  Created by Steve Huey on 6/20/17.
//  Copyright © 2017 Steve Huey. All rights reserved.
//

#import "Allergies.h"

@interface Allergies ()
@property (nonatomic, assign) NSUInteger score;
@end

@implementation Allergies
- (instancetype)initWithScore:(NSUInteger)score
{
   self = [super init];
   
   if (self)
   {
      _score = score;
   }
   
   return self;
}

- (BOOL)hasAllergy:(Allergen)allergen
{
   return (self.score & allergen);
}
@end