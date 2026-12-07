#import "RunLengthEncoding.h"

@implementation RunLengthEncoding

+ (NSString *)encode:(NSString *)text {
    unichar characterArray[text.length];
    [text getCharacters:characterArray range:NSMakeRange(0, text.length)];
    NSMutableArray *textParts = [NSMutableArray array];
    int runBegin = 0;
    int runEnd = 0;
    while (runBegin < text.length) {
        for (runEnd = runBegin + 1;
             runEnd < text.length && characterArray[runEnd] == characterArray[runBegin];
             runEnd++)
            ;
        if (runEnd > runBegin + 1) {
            [textParts addObject:@(runEnd - runBegin)];
        } else {
            [textParts addObject:@""];
        }
        [textParts addObject:[NSString stringWithCharacters:characterArray + runBegin length:1]];
        runBegin = runEnd;
    }
    return [textParts componentsJoinedByString:@""];
}

+ (NSString *)decode:(NSString *)compressedText {
    unichar characterArray[compressedText.length];
    [compressedText getCharacters:characterArray range:NSMakeRange(0, compressedText.length)];
    NSMutableArray *textParts = [NSMutableArray array];
    int groupBegin = 0;
    int groupEnd = 0;
    while (groupBegin < compressedText.length) {
        if (!isdigit(characterArray[groupBegin])) {
            [textParts addObject:[NSString stringWithCharacters:characterArray + groupBegin length:1]];
            groupBegin++;
        } else {
            for (groupEnd = groupBegin + 1; isdigit(characterArray[groupEnd]); groupEnd++)
                ;
            int runLength = [NSString stringWithCharacters:characterArray + groupBegin length:groupEnd - groupBegin].intValue;
            for (int i = 0; i < runLength; i++)
                [textParts addObject:[NSString stringWithCharacters:characterArray + groupEnd length:1]];
            groupBegin = groupEnd + 1;
        }
    }
    return [textParts componentsJoinedByString:@""];
}

@end
