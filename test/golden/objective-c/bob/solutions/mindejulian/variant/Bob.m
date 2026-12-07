@implementation Bob : NSObject

-(NSString*)hey: (NSString*)input {
	if ([self is_yelling:input]) {
		return @"Whoa, chill out!";
	}
	else if ([self is_question:input]) {
		return @"Sure.";
	}
	else if ([self is_empty:input]) {
		return @"Fine. Be that way!";
	}
	else {
		return @"Whatever.";
	}
}

-(bool)is_yelling:(NSString*)input {
	bool no_lowercase = [input rangeOfCharacterFromSet:[NSCharacterSet lowercaseLetterCharacterSet]].location == NSNotFound;
	bool contains_letters = [input rangeOfCharacterFromSet:[NSCharacterSet letterCharacterSet]].location != NSNotFound;
	return input.length >= 0 && no_lowercase && contains_letters;
}

-(bool)is_question:(NSString*)input {
	return [input hasSuffix:@"?"];
}

-(bool)is_empty:(NSString*)input {
	return [input stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]].length == 0;
}

@end