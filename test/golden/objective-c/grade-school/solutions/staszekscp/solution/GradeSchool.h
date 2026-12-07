//
//  GradeSchool.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef NSMutableDictionary<NSNumber *, NSMutableArray<NSString *>*> Grades;

@interface GradeSchool : NSObject

@property Grades* db;

- (id)init;
- (void)addStudentWithName:(NSString *)name andGrade:(NSNumber *)grade;
- (NSArray<NSString*>*)studentsInGrade:(NSNumber*)grade;
- (Grades*)sort;

@end
