module HanamiSpecHelpers
  SPEC_CLASS_SUFFIX = 'Spec'
  DEFAULT_SPEC_CLASS = Minitest::Spec
  TYPE_TO_SPEC_CLASS = {
    base: DEFAULT_SPEC_CLASS,
    feature: FeatureTest
  }

  def app
    Hanami.app
  end

  def deps(path, **options)
    begin
      app[path]
    rescue Dry::Core::Container::KeyError
      path
    end
  end

  def describe(path, type = :base, &block)
    # check for top-level call
    return super unless Minitest::Spec.describe_stack.empty?

    # defines a Minitest::Test subclass, choosing the needed subclass with 
    # 'type' argument.
    # Add a few helpers : 'subject'
    _named_class(path, type).class_eval do |current|
      let(:subject) { deps(path) }

      super('=>', &block)
    end
  end

  # alias for non top-level use..
  alias context describe

  private

  def _named_class(path, type)
    Object.const_set(
      _set_name(path.gsub('.', '_')),
      Class.new(spec_class(type))
    )
  end

  def _set_name(path)
    [ _camelize(path), SPEC_CLASS_SUFFIX ].join
  end

  def spec_class(type)
    TYPE_TO_SPEC_CLASS.fetch(type.to_sym, DEFAULT_SPEC_CLASS)
  end

  def constantize(str)
    Object.const_get(str)
  end

  def _support_module(opt)
    constantize(
      _camelize("test_support/#{opt}")
    )
  end

  def _camelize(str)
    app['inflector'].camelize(str)
  end
end

include HanamiSpecHelpers

