require "test_helper"

class AbapRepresentationNamesTest < RosettaTest
  track "abap"

  def test_renames_class_data
    assert_names(
      <<~SOLUTION,
        CLASS-DATA cache TYPE string.
      SOLUTION
      placeholders: %w[cache],
      unchanged: %w[string]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        CLASS zcl_leap DEFINITION PUBLIC.
        ENDCLASS.
        CLASS zcl_leap IMPLEMENTATION.
        ENDCLASS.
      SOLUTION
      placeholders: %w[zcl_leap],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        CONSTANTS c_max TYPE i VALUE 10.
      SOLUTION
      placeholders: %w[c_max],
      unchanged: %w[i]
    )
  end

  def test_renames_deferred_classes
    assert_names(
      <<~SOLUTION,
        CLASS lcl_helper DEFINITION DEFERRED.
      SOLUTION
      placeholders: %w[lcl_helper],
      unchanged: %w[]
    )
  end

  def test_renames_events
    assert_names(
      <<~SOLUTION,
        EVENTS changed.
      SOLUTION
      placeholders: %w[changed],
      unchanged: %w[]
    )
  end

  def test_renames_exporting_parameters
    assert_names(
      <<~SOLUTION,
        METHODS split EXPORTING REFERENCE(count) TYPE i.
      SOLUTION
      placeholders: %w[split count],
      unchanged: %w[i]
    )
  end

  def test_renames_field_symbols
    assert_names(
      <<~SOLUTION,
        FIELD-SYMBOLS <line> TYPE string.
      SOLUTION
      placeholders: %w[<line>],
      unchanged: %w[string]
    )
  end

  def test_renames_forms
    assert_names(
      <<~SOLUTION,
        FORM helper.
        ENDFORM.
      SOLUTION
      placeholders: %w[helper],
      unchanged: %w[]
    )
  end

  def test_renames_group_key_components
    assert_names(
      <<~SOLUTION,
        total = VALUE #( FOR GROUPS group OF line IN lines GROUP BY ( kind = line-key ) ( kind ) ).
      SOLUTION
      placeholders: %w[total kind],
      unchanged: %w[]
    )
  end

  def test_renames_index_variables
    assert_names(
      <<~SOLUTION,
        total = VALUE #( FOR line IN lines INDEX INTO index ( index ) ).
      SOLUTION
      placeholders: %w[total line index],
      unchanged: %w[]
    )
  end

  def test_renames_inline_declarations
    assert_names(
      <<~SOLUTION,
        DATA(count) = 0.
        count = count + 1.
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_inline_field_symbols
    assert_names(
      <<~SOLUTION,
        LOOP AT items ASSIGNING FIELD-SYMBOL(<line>).
        ENDLOOP.
      SOLUTION
      placeholders: %w[<line>],
      unchanged: %w[]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        INTERFACE lif_shape.
        ENDINTERFACE.
      SOLUTION
      placeholders: %w[lif_shape],
      unchanged: %w[]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        total = VALUE #( LET half = 2 IN ( half ) ).
      SOLUTION
      placeholders: %w[total half],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        total = VALUE #( FOR line IN lines ( line ) ).
      SOLUTION
      placeholders: %w[total line],
      unchanged: %w[]
    )
  end

  def test_renames_methods_and_parameters
    assert_names(
      <<~SOLUTION,
        CLASS zcl_leap DEFINITION PUBLIC.
          PUBLIC SECTION.
            METHODS leap IMPORTING year TYPE i RETURNING VALUE(result) TYPE abap_bool.
        ENDCLASS.
        CLASS zcl_leap IMPLEMENTATION.
          METHOD leap.
            result = xsdbool( year MOD 4 = 0 ).
          ENDMETHOD.
        ENDCLASS.
      SOLUTION
      placeholders: %w[zcl_leap leap year result],
      unchanged: %w[xsdbool abap_bool]
    )
  end

  def test_renames_reduce_accumulators
    assert_names(
      <<~SOLUTION,
        total = REDUCE i( INIT count = 0 FOR word IN words NEXT count = count + 1 ).
      SOLUTION
      placeholders: %w[total count word],
      unchanged: %w[]
    )
  end

  def test_renames_statics
    assert_names(
      <<~SOLUTION,
        STATICS calls TYPE i.
      SOLUTION
      placeholders: %w[calls],
      unchanged: %w[i]
    )
  end

  def test_renames_structure_types_and_components
    assert_names(
      <<~SOLUTION,
        TYPES: BEGIN OF ty_pair,
                 key TYPE string,
               END OF ty_pair.
      SOLUTION
      placeholders: %w[ty_pair key],
      unchanged: %w[string]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        TYPES ty_line TYPE string.
      SOLUTION
      placeholders: %w[ty_line],
      unchanged: %w[string]
    )
  end

  def test_renames_undeclared_assignments
    assert_names(
      <<~SOLUTION,
        total = 1.
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        DATA count TYPE i.
        count = 1.
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[i]
    )
  end

  def test_keeps_class_attributes_from_the_library
    assert_names(
      <<~SOLUTION,
        total = cl_abap_char_utilities=>newline.
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[cl_abap_char_utilities newline]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        total = to_upper( val = sy-datum ).
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[to_upper val sy datum]
    )
  end
end
