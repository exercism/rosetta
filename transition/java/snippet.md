# How Rosetta differs from the original snippet extractor for Java

These are the Java-specific changes:

- **The snippet shows the code inside the class.** The original snippet extractor showed the class declaration too. The name of the class is usually the same in every solution, so leaving it out gives the card more room for the student's code. The code's indentation goes too. For example, the snippet for this file used to start at `class Leap {`, and now shows only the method:
  ```java
  class Leap {
      boolean isLeapYear(int year) {
          return year % 4 == 0;
      }
  }
  ```
  If the file has several classes, enums, records or interfaces, the snippet keeps all of their declarations. It also keeps the declaration of an enum, a record or an interface that is on its own in the file.
- **The snippet keeps a `//` or `/*` inside a string, and the rest of its line.** The original snippet extractor took `//` in a string for the start of a comment and cut the line there. For example, the snippet for this file used to show `String url = "http:`, and now shows the whole line:
  ```java
  class Leap {
      boolean isLeapYear(int year) {
          String url = "http://example.com";
          return year % 4 == 0;
      }
  }
  ```

## Global changes

Additionally, there are global changes that apply (see the [transition README](../README.md#snippet) for full details):

- Every comment is removed, wherever it is.
- Tracks without their own rules lose their comments too.
