class NpqSeparation::Admin::FeaturesController < NpqSeparation::AdminController
  before_action :require_super_admin

  def index
    @features = Feature::FEATURE_FLAG_KEYS
  end

  def show
    @feature = params[:id]
    @feature_flag_form = FeatureFlagForm.new
    unless Feature::FEATURE_FLAG_KEYS.include?(@feature)
      redirect_back fallback_location: npq_separation_admin_features_path
    end
  end

  def update
    @feature = params[:id]

    params.permit!
    @feature_flag_form = FeatureFlagForm.new(params[:feature_flag_form])
    @feature_flag_form.expected_feature_flag_name = @feature
    if @feature_flag_form.valid?
      if Flipper.enabled?(@feature)
        Flipper.disable(@feature)
        flash[:success] = "You have turned the #{@feature} feature flag off."
      else
        Flipper.enable(@feature)
        flash[:success] = "You have turned the #{@feature} feature flag on."
      end
      redirect_to npq_separation_admin_feature_path(@feature)
    else
      render :show
    end
  end
end
