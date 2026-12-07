#import "Allergies.h"

@interface Allergies ()
@property (assign, nonatomic) Allergen score;
@end

@implementation Allergies
- (instancetype)initWithScore:(Allergen)score {
    self = [super init];
    self.score = score;
    return self;
}
- (BOOL)hasAllergy:(Allergen)allergen {
    return (self.score & allergen) == allergen;
}
@end
