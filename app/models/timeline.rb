class Timeline 
  def initialize(users, scope: Shout)
    @users = users
  end

  def shouts
    scope.where(user_id: users).order(created_at: :desc)

  end
  
  def to_partial_path
    "timelines/timeline" 
  end
  private

  attr_reader :users, scope :name, -> { where(:attibute => value)}
  # Ex:- scope :active, -> {where(:active => true)}
end