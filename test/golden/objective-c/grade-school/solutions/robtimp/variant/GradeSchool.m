//
//  GradeSchool.m
//  GradeSchool
//
//  Created by Rob Hudson on 1/2/16.
//  Copyright © 2016 Rob Hudson. All rights reserved.
//

#import "GradeSchool.h"

@implementation GradeSchool {
    NSMutableDictionary *_db;
}

- (instancetype)init {
    self = [super init];
    
    if (self) {
        _db = [[NSMutableDictionary alloc] init];
    }
    
    return self;
}

- (NSDictionary *)db {
    return _db;
}

- (void)addStudentWithName:(NSString *)name andGrade:(NSNumber *)grade {
    NSMutableArray *students = [_db objectForKey:grade];
    
    if (students) {
        [students removeObject:name];
    } else {
        students = @[name].mutableCopy;
    }
    
    [_db setObject:students forKey:grade];
}

- (NSArray *)studentsInGrade:(NSNumber *)grade {
    NSArray *students = [_db objectForKey:grade];
    
    if (!students) {
        students = @[];
    }
    
    return students;
}

- (NSDictionary *)sort {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    
    for (NSNumber *key in _db) {
        NSArray *array = [_db objectForKey:key];
        NSArray *sortedArray = [array sortedArrayUsingSelector:@selector(localizedCaseInsensitiveCompare:)];
        [result setObject:sortedArray forKey:key];
    }
    
    return result;
}

@end