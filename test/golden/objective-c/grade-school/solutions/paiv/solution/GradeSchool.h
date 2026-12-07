#import <Foundation/Foundation.h>

@interface GradeSchool : NSObject
- (NSDictionary<NSNumber*, NSArray<NSString*>*>*)db;
- (NSDictionary<NSNumber*, NSArray<NSString*>*>*)sort;
- (void)addStudentWithName:(NSString*)name andGrade:(NSNumber*)grade;
- (NSArray<NSString*>*)studentsInGrade:(NSNumber*)grade;
@end
