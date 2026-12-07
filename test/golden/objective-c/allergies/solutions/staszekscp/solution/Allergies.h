#import <Foundation/Foundation.h>

typedef enum {
    AllergenEggs,
    AllergenPeanuts,
    AllergenShellfish,
    AllergenStrawberries,
    AllergenTomatoes,
    AllergenChocolate,
    AllergenPollen,
    AllergenCats
} Allergen;

@interface Allergies : NSObject

@property int score;

- (id)initWithScore:(int)score;
- (BOOL)hasAllergy:(Allergen)allergen;

@end
