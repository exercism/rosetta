require "test_helper"

class X8664AssemblyRepresentationPreprocessorTest < RosettaTest
  track "x86-64-assembly"

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      %include "debug.mac"
      count:
          ret
    SOLUTION
      count:
          ret
    SAME
  end

  def test_ignores_spaces_in_preprocessor_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      %ifidn __OUTPUT_FORMAT__,elf64
      %endif
    SOLUTION
      %ifidn  __OUTPUT_FORMAT__, elf64
      %endif
    SAME
  end

  def test_keeps_macro_calls_apart_from_instructions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      %macro twice 1
          add %1, %1
      %endmacro
      count:
          twice rax
          ret
    SOLUTION
      count:
          add rax, rax
          ret
    DIFFERENT
  end

  def test_keeps_preprocessor_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      %ifidn __OUTPUT_FORMAT__,elf64
      %endif
    SOLUTION
      %ifidn __OUTPUT_FORMAT__,macho64
      %endif
    DIFFERENT
  end
end
