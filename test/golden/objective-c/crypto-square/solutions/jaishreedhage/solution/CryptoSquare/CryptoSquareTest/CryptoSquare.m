//
//  CryptoSquare.m
//  CryptoSquare
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "CryptoSquare.h"

@interface CryptoSquare ()

@property (nonatomic,strong,readwrite) NSString *text;
@property (nonatomic,readwrite) NSUInteger numberOfColumns;
@property (nonatomic,readwrite) NSUInteger numberOfRows;
@property (nonatomic,strong,readwrite) NSArray<NSString *> *plaintextSegments;
@property (nonatomic,strong,readwrite) NSString *cipherText;
@property (nonatomic,strong,readwrite) NSString *normalizedCipherText;

@end

@implementation CryptoSquare

-(instancetype)initWithText:(NSString *)text{
    self = [super init];
    if(self){
        self.text = text;
        [self normalizePlaintext];
    }
    return self;
}

-(NSString *)normalizePlaintext{
    
    self.text = [self.text lowercaseString];
    NSMutableCharacterSet *set = [NSMutableCharacterSet whitespaceCharacterSet];
    [set formUnionWithCharacterSet:[NSMutableCharacterSet punctuationCharacterSet]];
    [set formUnionWithCharacterSet:[NSMutableCharacterSet symbolCharacterSet]];
    self.text = [[self.text componentsSeparatedByCharactersInSet:set] componentsJoinedByString:@""];
    
    self.numberOfColumns = ceil(sqrt(self.text.length));
    NSInteger a = abs(((self.numberOfColumns - 1) * self.numberOfColumns)-self.text.length);
    NSInteger b = abs((self.numberOfColumns * self.numberOfColumns)-self.text.length);
    
    self.numberOfRows =  a>b?self.numberOfColumns:self.numberOfColumns-1;
    if(a==b){
        self.numberOfRows = self.numberOfColumns;
    }
    NSMutableArray *plainText = [NSMutableArray array];
    for(int i=0,k=0;i<self.text.length;i++){
        k++;
        if(k%self.numberOfColumns==0)
            [plainText addObject:[self.text substringWithRange:NSMakeRange(k-self.numberOfColumns, self.numberOfColumns)]];
        else if(i+1==self.text.length)
            [plainText addObject:[self.text substringFromIndex:k-(k%self.numberOfColumns)]];
    }
    
    self.plaintextSegments = plainText;
    
    NSMutableString *cipher = [NSMutableString string];
    NSMutableString *normalizedCipher = [NSMutableString string];
    
    for(int i=0;i<self.numberOfColumns;i++){
        for(int j=0;j<self.numberOfRows;j++){
            if(i<self.plaintextSegments[j].length){
                [cipher appendFormat:@"%c",[self.plaintextSegments[j] characterAtIndex:i]];
            }
        }
    }
    
    int rows;
    for(rows=0;rows<self.text.length/self.numberOfRows;rows++){
        [normalizedCipher appendString:[cipher substringWithRange:NSMakeRange(rows*self.numberOfRows, self.numberOfRows)]];
        if(rows+1!=self.text.length/self.numberOfRows)
            [normalizedCipher appendFormat:@" "];
    }
    
    if(self.text.length%self.numberOfRows!=0){
        [normalizedCipher appendFormat:@" "];
        [normalizedCipher appendString:[cipher substringFromIndex:(rows*self.numberOfRows)]];
    }
    
    
    self.cipherText = cipher;
    self.normalizedCipherText = normalizedCipher;
    
    return self.text;
    
}

@end