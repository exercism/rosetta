#import "GradeSchool.h"

@interface GradeSchool ()
@property (strong, nonatomic) NSMutableDictionary* registry;
@end

@implementation GradeSchool

- (instancetype)init {
    self = [super init];
    self.registry = [NSMutableDictionary dictionary];
    return self;
}

- (NSDictionary<NSNumber *,NSArray<NSString *> *> *)db {
    return [self.registry copy];
}

- (NSDictionary<NSNumber *,NSArray<NSString *> *> *)sort {
    NSArray* keys = [self.registry.allKeys sortedArrayUsingSelector:@selector(integerValue)];
    NSMutableDictionary* result = [NSMutableDictionary dictionary];
    [keys enumerateObjectsUsingBlock:^(id key, NSUInteger idx, BOOL* stop) {
        result[key] = [self.registry[key] sortedArrayUsingSelector:@selector(compare:)];
    }];
    return result;
}

- (void)addStudentWithName:(NSString *)name andGrade:(NSNumber *)grade {
    NSArray* names = self.registry[grade];
    if (names) {
        names = [names arrayByAddingObject:name];
    }
    else {
        names = [NSArray arrayWithObject:name];
    }
    self.registry[grade] = names;
}

- (NSArray<NSString *> *)studentsInGrade:(NSNumber *)grade {
    NSArray* names = self.registry[grade];
    if (!names) {
        names = @[];
    }
    return names;
}

@end
