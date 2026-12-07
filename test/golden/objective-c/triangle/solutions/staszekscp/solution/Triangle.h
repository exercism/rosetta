//
//  Triangle.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef enum {
    TriangleKindEquilateral,
    TriangleKindIsosceles,
    TriangleKindScalene,
} TriangleKind;

@interface Triangle : NSObject

+ (TriangleKind)kindForSides:(float)a :(float)b :(float)c;

@end
