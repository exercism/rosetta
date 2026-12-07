//
//  CryptoSquare.h
//  CryptoSquare
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface CryptoSquare : NSObject

@property (nonatomic,strong,readonly) NSString *text;
@property (nonatomic,readonly) NSUInteger numberOfColumns;
@property (nonatomic,readonly) NSUInteger numberOfRows;
@property (nonatomic,strong,readonly) NSArray<NSString *> *plaintextSegments;
@property (nonatomic,strong,readonly) NSString *cipherText;
@property (nonatomic,strong,readonly) NSString *normalizedCipherText;

-(instancetype)initWithText:(NSString *)text;
-(NSString *)normalizePlaintext;

@end