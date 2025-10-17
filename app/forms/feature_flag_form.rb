class FeatureFlagForm
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :feature_flag_name
  attribute :expected_feature_flag_name

  validates :feature_flag_name, presence: true, inclusion: { in: :expected_feature_flag_names }

  def expected_feature_flag_names
    [expected_feature_flag_name]
  end

end
