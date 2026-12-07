//
//  GradeSchool.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "GradeSchool.h"

@interface GradeSchool ()

@property (nonatomic, strong) NSMutableDictionary *studentsByGrade;

@end

@implementation GradeSchool

- (NSMutableDictionary *)studentsByGrade
{
    if (!_studentsByGrade) {
        _studentsByGrade = [NSMutableDictionary dictionary];
    }
    return _studentsByGrade;
}

- (NSDictionary *)db
{
    return self.studentsByGrade;
}

- (NSDictionary *)sort
{
    NSMutableDictionary *sortedStudentsByGrade = [NSMutableDictionary dictionary];
    [self.studentsByGrade enumerateKeysAndObjectsUsingBlock:^(NSNumber *grade, NSArray *students, BOOL *stop) {
        sortedStudentsByGrade[grade] = [students sortedArrayUsingSelector:@selector(compare:)];
    }];
    return sortedStudentsByGrade;
}

- (NSArray *)studentsInGrade:(NSNumber *)grade
{
    //never return nil
    return self.studentsByGrade[grade] ?: @[];
}


- (void)addStudentWithName:(NSString *)name andGrade:(NSNumber *)grade
{
    NSMutableArray *students = self.studentsByGrade[grade];
    if (!students) {
        students = [NSMutableArray array];
        self.studentsByGrade[grade] = students;
    }
    [students removeObject:name];
}

@end