# Returns the names of the LINQ methods called in the solution, sorted and
# without repeats, such as ["Select", "Where"]:
#
#   collection.Where(predicate)            ->  "Where"
#   Enumerable.Range(1, 3)                 ->  "Range"
#   from x in xs where x > 1 select x * 2  ->  "Select", "Where"
#
# Rosetta has no type checker, so this command goes by the method's name.
# When a name could belong to another type's method, it leaves the call
# out, because a missed comment is better than a wrong one.
module Rosetta::Languages::CSharp::Analysis
  class LinqMethods
    include Mandate

    initialize_with :tree

    # List, string and StringBuilder have their own Append, Contains, Reverse
    # and ToArray, so this list of LINQ's extension methods leaves them out.
    EXTENSIONS = [
      "Aggregate", "AggregateBy", "All", "Any", "AsEnumerable", "AsParallel", "AsQueryable", "Average", "Cast",
      "Chunk", "Concat", "Count", "CountBy", "DefaultIfEmpty", "Distinct", "DistinctBy", "ElementAt",
      "ElementAtOrDefault", "Except", "ExceptBy", "First", "FirstOrDefault", "GroupBy", "GroupJoin", "Intersect",
      "IntersectBy", "Join", "Last", "LastOrDefault", "LeftJoin", "LongCount", "Max", "MaxBy", "Min", "MinBy",
      "OfType", "Order", "OrderBy", "OrderByDescending", "OrderDescending", "Prepend", "RightJoin", "Select",
      "SelectMany", "SequenceEqual", "Single", "SingleOrDefault", "Skip", "SkipLast", "SkipWhile", "Sum", "Take",
      "TakeLast", "TakeWhile", "ThenBy", "ThenByDescending", "ToDictionary", "ToHashSet", "ToList", "ToLookup",
      "Union", "UnionBy", "Where", "Zip"
    ].to_set.freeze

    LINQ_CLASSES = ["Enumerable", "Queryable", "ParallelEnumerable"].freeze

    CLAUSES = { "where_clause" => "Where", "select_clause" => "Select", "let_clause" => "Select",
                "order_by_clause" => "OrderBy", "group_clause" => "GroupBy", "join_clause" => "Join" }.freeze

    def call
      found = Set.new
      tree.each_descendant do |node|
        case node.type
        when "invocation_expression" then found << linq_method(node)
        when "query_expression" then found.merge(query_methods(node))
        end
      end
      found.delete(nil).sort
    end

    private
    # A call on a type, such as Enumerable.Range, string.Concat or
    # ListOps.Reverse, is LINQ's only if the type is. A name with a capital
    # names a type. A call to an extension method defined in the solution
    # calls the solution's own method.
    # collection.Where(predicate)  ->  "Where"
    def linq_method(invocation)
      function = invocation[:function]
      return unless function&.type == "member_access_expression"

      receiver = function[:expression]
      name = function[:name]
      name = name.named_children.first if name.type == "generic_name"
      type_name = receiver.type == "identifier" && receiver.text.match?(/\A[A-Z]/)
      return name.text if type_name && LINQ_CLASSES.include?(receiver.text)
      return if type_name || receiver.type == "predefined_type"

      name.text if EXTENSIONS.include?(name.text) && !own_extensions.include?(name.text)
    end

    # Each clause counts as its LINQ method, and each `from` after the first
    # as SelectMany.
    # from x in xs from y in ys where x > y select x  ->  "SelectMany", "Where", "Select"
    def query_methods(query)
      clauses = query.named_children
      froms = clauses.count { |clause| clause.type == "from_clause" }
      clauses.filter_map { |clause| CLAUSES[clause.type] } + (["SelectMany"] * (froms - 1))
    end

    memoize
    def own_extensions
      names = Set.new
      tree.each_descendant do |node|
        next unless node.type == "method_declaration"

        first = node[:parameters]&.named_children&.first
        names << node[:name].text if first&.children&.any? { |child| child.type == "modifier" && child.text == "this" }
      end
      names
    end
  end
end
