require "test_helper"

class CppRepresentationDeclarationsTest < RosettaTest
  track "cpp"

  def test_ignores_class_and_typename_in_templates
    assert_same_representation <<~SOLUTION, <<~SAME
      template <class Item> Item first(Item item) { return item; }
    SOLUTION
      template <typename Item> Item first(Item item) { return item; }
    SAME
  end

  def test_keeps_delete_apart_from_delete_array
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void clear(int* items) { delete[] items; }
    SOLUTION
      void clear(int* items) { delete items; }
    DIFFERENT
  end

  def test_keeps_enum_class_apart_from_enum
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum class Color { Red };
    SOLUTION
      enum Color { Red };
    DIFFERENT
  end

  def test_keeps_enum_struct_apart_from_enum
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum struct Color { Red };
    SOLUTION
      enum Color { Red };
    DIFFERENT
  end

  def test_keeps_friend_class_apart_from_friend_struct
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Car { friend class Garage; };
    SOLUTION
      class Car { friend struct Garage; };
    DIFFERENT
  end

  def test_keeps_global_delete_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void clear(int* items) { ::delete items; }
    SOLUTION
      void clear(int* items) { delete items; }
    DIFFERENT
  end

  def test_keeps_global_new_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int* make() { return ::new int; }
    SOLUTION
      int* make() { return new int; }
    DIFFERENT
  end

  def test_keeps_one_declaration_apart_from_two
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int first, second;
    SOLUTION
      int first; int second;
    DIFFERENT
  end

  def test_keeps_protected_apart_from_private
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Car { protected: int speed; };
    SOLUTION
      class Car { private: int speed; };
    DIFFERENT
  end

  def test_keeps_public_and_private_inheritance_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Car : public Vehicle {};
    SOLUTION
      class Car : private Vehicle {};
    DIFFERENT
  end

  def test_keeps_public_apart_from_private
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Car { public: int speed; };
    SOLUTION
      class Car { private: int speed; };
    DIFFERENT
  end

  def test_keeps_the_value_of_each_field
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct Point { int left = 1, right; };
    SOLUTION
      struct Point { int left, right = 1; };
    DIFFERENT
  end

  def test_keeps_the_value_of_each_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int first = 1, second;
    SOLUTION
      int first, second = 1;
    DIFFERENT
  end

  def test_keeps_using_enum_apart_from_using
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct Garage { using enum Color; };
    SOLUTION
      struct Garage { using Color; };
    DIFFERENT
  end

  def test_keeps_using_in_classes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct Car : Vehicle {
          using Vehicle::Vehicle;
      };
    SOLUTION
      struct Car : Vehicle {
      };
    DIFFERENT
  end
end
