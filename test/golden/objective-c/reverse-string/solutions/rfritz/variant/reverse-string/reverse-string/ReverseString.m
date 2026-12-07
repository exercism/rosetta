#import "ReverseString.h"

@implementation NSString (reverseString)

- (NSString *)reverseString {
    NSMutableString *rs = [NSMutableString stringWithCapacity:self.length];
    NSUInteger i = self.length;
    
    /*
     * This works only for single-grapheme UTF-16 strings.  In full generality, handling grapheme
     * clusters, the code would be quite complex, since each cluster would have to be identified.
     * The code would be something like:
     *   split string into an array of substrings, one for each grapheme cluster
     *   reverse array
     *   pack array back into a single string
     *
     * This would probably be faster if the entire string was converted an array of unichar's
     * which was then reversed by simple array operations and a new string constructed, but
     * the gain in performance would probably be slight for short strings and an infrequently
     * used category.
     */

    for(; i >= 0; i--) {
        [rs appendString:[self substringWithRange:NSMakeRange(i-1, 1)]];
    }
    return rs;
}

@end
