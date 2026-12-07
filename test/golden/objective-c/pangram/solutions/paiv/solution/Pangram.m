#import "Pangram.h"

@implementation Pangram
+ (BOOL)isPangram:(NSString *)input {
    NSCharacterSet* abc = [NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyz"];
    NSCharacterSet* inputSet = [NSCharacterSet characterSetWithCharactersInString:input.lowercaseString];
    return [inputSet isSupersetOfSet:abc];
}
@end
