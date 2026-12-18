module SessionHelper
  def login(status: 200)
    OmniAuth.config.mock_auth[:heroku] = OmniAuth::AuthHash.new({
      :provider => 'heroku',
      :credentials => {
        :token => '4321'
      },
      :info => {
        :email => 'foo@bar.com'
      }
    })

    get '/auth/heroku/callback'

    Excon.stub({
      host: 'api.heroku.com',
      path: '/apps/foobar',
      method: :get
    }, {status: status})
  end
end
