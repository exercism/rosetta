@implementation HelloWorld : NSObject

-(NSString*) hello: (NSString*)name {
	if (name == nil) {
		name = @"World";
	}
	return [NSString stringWithFormat:@"Hello, %@!", name];
}
@end